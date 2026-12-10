"""Verify upstream native artifacts and publish a signed Homebrew formula update.

The update is a pull request that merges itself once the installation tests pass,
so `brew upgrade` follows releases without manual review; older proposals it
supersedes are closed."""
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import re
import tempfile
from urllib.error import HTTPError
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]
REPOSITORY = "legra-ai/homebrew-tap"
UPSTREAM = "https://github.com/legra-ai/inference-engine"
TARGETS = ("aarch64-apple-darwin", "x86_64-unknown-linux-gnu", "aarch64-unknown-linux-gnu")


def number(tag):
    match = re.fullmatch(r"v0\.1\.0-alpha\.([1-9][0-9]*)", tag)
    if match is None:
        raise ValueError("Unsupported inference-engine release version: " + tag)
    return int(match[1])


def api(path, body=None, method=None):
    if not path.startswith("/") or "://" in path:
        raise ValueError("Expected an API-relative path")
    headers = {"Accept": "application/vnd.github+json", "User-Agent": "legra-formula-sync",
               "Content-Type": "application/json"}
    if token := os.environ.get("GH_TOKEN"):
        headers["Authorization"] = "Bearer " + token
    data = None if body is None else json.dumps(body).encode()
    request = Request("https://api.github.com" + path, data=data, headers=headers, method=method)
    try:
        with urlopen(request, timeout=30) as response:
            payload = response.read(4 * 1024 * 1024 + 1)
    except HTTPError as error:
        if error.code == 404:
            error.close()
            return None
        raise
    if len(payload) > 4 * 1024 * 1024:
        raise ValueError("Oversized API response")
    return json.loads(payload)


def download(url, limit):
    with urlopen(Request(url, headers={"User-Agent": "legra-formula-sync"}), timeout=30) as response:
        payload = response.read(limit + 1)
    if len(payload) > limit:
        raise ValueError("Oversized release metadata")
    return payload


def checksum(url, limit):
    digest = hashlib.sha256()
    size = 0
    with urlopen(Request(url, headers={"User-Agent": "legra-formula-sync"}), timeout=30) as response:
        while block := response.read(64 * 1024):
            size += len(block)
            if size > limit:
                raise ValueError("Oversized native archive")
            digest.update(block)
    if size == 0:
        raise ValueError("Empty native archive")
    return digest.hexdigest()


def latest(releases):
    if releases is None or len(releases) > 100:
        raise ValueError("Expected at most 100 upstream releases")
    published = [release for release in releases
                 if release.get("draft") is False and release.get("prerelease") is True
                 and re.fullmatch(r"v0\.1\.0-alpha\.[1-9][0-9]*", release["tag_name"])]
    if not published:
        raise ValueError("No published inference-engine alpha release")
    return max(published, key=lambda release: number(release["tag_name"]))


def verified_formula(release):
    number(release["tag_name"])
    if release.get("draft") is not False or release.get("prerelease") is not True:
        raise ValueError("Expected a published alpha release")
    version = release["tag_name"][1:]
    base = UPSTREAM + "/releases/download/" + release["tag_name"] + "/"
    assets = release["assets"]
    if len(assets) > 64 or len({asset["name"] for asset in assets}) != len(assets):
        raise ValueError("Invalid or duplicate release asset")
    assets = {asset["name"]: asset for asset in assets}

    def artifact(name, binary=False):
        asset = assets.get(name)
        if asset is None or asset["browser_download_url"] != base + name:
            raise ValueError("Missing or untrusted release asset: " + name)
        data = None if binary else download(base + name, 64 * 1024)
        actual = checksum(base + name, 512 * 1024 * 1024) if binary else hashlib.sha256(data).hexdigest()
        if asset.get("digest") != "sha256:" + actual:
            raise ValueError("Release asset checksum differs: " + name)
        return actual if binary else data

    revisions = set()
    expected = {}
    for target in TARGETS:
        manifest = json.loads(artifact("inference-engine-" + target + ".json"))
        archive = "inference-engine-" + target + ".zip"
        if (manifest["version"], manifest["target"], manifest["archive"]) != (version, target, archive):
            raise ValueError("Native manifest identity mismatch")
        if not re.fullmatch(r"[0-9a-f]{40}", manifest["revision"]):
            raise ValueError("Invalid source revision")
        revisions.add(manifest["revision"])
        actual = artifact(archive, binary=True)
        if actual != manifest["archive_sha256"]:
            raise ValueError("Native archive checksum differs from manifest")
        if artifact(archive + ".sha256").decode() != actual + "  " + archive + "\n":
            raise ValueError("Native archive checksum file differs")
        expected[base + archive] = actual
    if len(revisions) != 1 or revisions != {release["target_commitish"]}:
        raise ValueError("Native source revision mismatch")
    formula = artifact("inference-engine.rb")
    text = formula.decode()
    pairs = re.findall(r'url "([^"\n]+)"\s+sha256 "([0-9a-f]{64})"', text)
    if (not text.startswith("class InferenceEngine < Formula\n")
            or re.findall(r'^  version "([^"\n]+)"$', text, re.M) != [version]
            or len(pairs) != 3 or dict(pairs) != expected):
        raise ValueError("Homebrew formula differs from verified release archives")
    return formula


def needs_update(current_formula, formula, tag):
    proposed = number(tag)
    if current_formula is not None:
        current = re.findall(rb'^  version "([^"\n]+)"$', current_formula, re.M)
        if len(current) != 1:
            raise ValueError("Expected one installed formula version")
        previous = number("v" + current[0].decode())
        if proposed < previous:
            raise ValueError("Refusing formula downgrade")
        if proposed == previous:
            if current_formula != formula:
                raise ValueError("Published formula changed for an existing version")
            return False
    return True


def install_formula(path, formula, tag):
    if not needs_update(path.read_bytes() if path.exists() else None, formula, tag):
        return False
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as staged:
        temporary = Path(staged.name)
        staged.write(formula)
    try:
        temporary.chmod(0o644)
        temporary.replace(path)
    finally:
        temporary.unlink(missing_ok=True)
    return True


def verify_existing_branch(formula, branch, base, head):
    existing = api("/repos/" + REPOSITORY + "/contents/Formula/inference-engine.rb?ref=" + branch)
    if existing is None or base64.b64decode(existing["content"]) != formula:
        raise ValueError("Existing update branch differs from the published formula")
    commit = api("/repos/" + REPOSITORY + "/git/commits/" + head)
    verification = commit.get("verification")
    if verification is None or verification.get("verified") is not True:
        raise ValueError("Existing formula commit is not GitHub-verified")
    files = api("/repos/" + REPOSITORY + "/compare/" + base + "..." + head)["files"]
    if (len(files) != 1 or files[0]["filename"] != "Formula/inference-engine.rb"
            or files[0]["status"] not in ("added", "modified")):
        raise ValueError("Existing update branch contains unrelated changes")


def propose(formula, tag):
    """Create a GitHub-signed commit on a dedicated branch, then a reviewable PR."""
    number(tag)
    base = api("/repos/" + REPOSITORY + "/git/ref/heads/main")["object"]["sha"]
    current = api("/repos/" + REPOSITORY + "/contents/Formula/inference-engine.rb?ref=" + base)
    current_formula = base64.b64decode(current["content"]) if current is not None else None
    if not needs_update(current_formula, formula, tag):
        print("Main already contains the published formula")
        return
    branch = "automation/inference-engine-" + tag[1:]
    ref = api("/repos/" + REPOSITORY + "/git/ref/heads/" + branch)
    if ref is None:
        api("/repos/" + REPOSITORY + "/git/refs", {"ref": "refs/heads/" + branch, "sha": base})
    if ref is None or ref["object"]["sha"] == base:
        # A previous attempt may have created only the unchanged staging ref.
        # The same expected-head mutation safely resumes that exact state.
        result = api("/graphql", {
            "query": "mutation($input:CreateCommitOnBranchInput!){createCommitOnBranch(input:$input){commit{oid signature{isValid}}}}",
            "variables": {"input": {
                "branch": {"repositoryNameWithOwner": REPOSITORY, "branchName": branch},
                "expectedHeadOid": base,
                "message": {"headline": "chore(formula): update inference-engine to " + tag[1:]},
                "fileChanges": {"additions": [{"path": "Formula/inference-engine.rb",
                    "contents": base64.b64encode(formula).decode()}]}}}})
        if result.get("errors"):
            raise ValueError("Formula commit failed: " + json.dumps(result["errors"]))
        commit = result["data"]["createCommitOnBranch"]["commit"]
        signature = commit.get("signature")
        if signature is None or signature.get("isValid") is not True:
            raise ValueError("Formula commit is not GitHub-verified")
    else:
        verify_existing_branch(formula, branch, base, ref["object"]["sha"])
    pulls = api("/repos/" + REPOSITORY + "/pulls?state=all&head=legra-ai:" + branch)
    if pulls:
        if len(pulls) != 1 or pulls[0]["state"] != "open":
            raise ValueError("Formula update PR is already closed; owner review required")
        pull = pulls[0]
    else:
        pull = api("/repos/" + REPOSITORY + "/pulls", {
            "title": "chore(formula): update inference-engine to " + tag[1:], "head": branch, "base": "main",
            "body": "Copies the generated formula from " + UPSTREAM + "/releases/tag/" + tag
                    + ". All three Homebrew archives, manifests, source revisions, checksum files and formula URLs were verified before this proposal. It merges itself once the installation tests pass."})
    print(pull["html_url"])
    publish(pull)
    retire_superseded(tag)


def publish(pull):
    """Merge once the required checks pass: auto-merge while they run, or now if they already passed."""
    result = api("/graphql", {
        "query": "mutation($id:ID!){enablePullRequestAutoMerge(input:{pullRequestId:$id,mergeMethod:SQUASH}){pullRequest{number}}}",
        "variables": {"id": pull["node_id"]}})
    errors = result.get("errors") or []
    if not errors:
        return
    if any("clean status" in error.get("message", "") for error in errors):
        api("/repos/" + REPOSITORY + "/pulls/" + str(pull["number"]) + "/merge",
            {"merge_method": "squash", "sha": pull["head"]["sha"]}, method="PUT")
        return
    raise ValueError("Enabling auto-merge failed: " + json.dumps(errors))


def retire_superseded(tag):
    """Close open formula PRs for older releases; the newest one supersedes them."""
    current = number(tag)
    for pull in api("/repos/" + REPOSITORY + "/pulls?state=open&per_page=100") or []:
        match = re.fullmatch(r"automation/inference-engine-0\.1\.0-alpha\.([1-9][0-9]*)", pull["head"]["ref"])
        if match and int(match[1]) < current:
            api("/repos/" + REPOSITORY + "/issues/" + str(pull["number"]) + "/comments",
                {"body": "Superseded by the inference-engine " + tag[1:] + " formula update."})
            api("/repos/" + REPOSITORY + "/pulls/" + str(pull["number"]), {"state": "closed"}, method="PATCH")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--propose", action="store_true")
    args = parser.parse_args()
    release = latest(api("/repos/legra-ai/inference-engine/releases?per_page=100"))
    formula = verified_formula(release)
    changed = install_formula(ROOT / "Formula/inference-engine.rb", formula, release["tag_name"])
    if changed and args.propose:
        propose(formula, release["tag_name"])
    print("Formula updated" if changed else "Formula already matches the published release")


if __name__ == "__main__":
    main()
