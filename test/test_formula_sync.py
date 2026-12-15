"""Only a complete published upstream release may update a Homebrew formula."""
import copy
import base64
import hashlib
import importlib.util
import json
import io
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("sync_formula", ROOT / "scripts/sync-formula.py")
sync = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sync)
ENGINE = sync.SOURCES["inference-engine"]
DOTENVAGE = sync.SOURCES["dotenvage"]

class SyncTests(unittest.TestCase):
    def fixture(self, source=ENGINE, version="0.1.14"):
        base = source.upstream + "/releases/download/v" + version + "/"
        payloads = {}
        lines = ["class " + source.class_name + " < Formula", '  version "' + version + '"']
        for target in sync.TARGETS:
            name = source.name + "-" + target + ".zip"
            data = b"original binary archive " + target.encode()
            digest = hashlib.sha256(data).hexdigest()
            payloads[base + name] = data
            payloads[base + name + ".sha256"] = (digest + "  " + name + "\n").encode()
            manifest = {"version": version, "revision": "a" * 40, "target": target,
                        "archive": name, "archive_sha256": digest, "binary_sha256": "b" * 64}
            payloads[base + source.name + "-" + target + ".json"] = json.dumps(manifest).encode()
            lines += ['  url "' + base + name + '"', '  sha256 "' + digest + '"']
        formula = ("\n".join(lines) + "\nend\n").encode()
        payloads[base + source.name + ".rb"] = formula
        assets = [{"name": url.rsplit("/", 1)[1], "browser_download_url": url,
                   "digest": "sha256:" + hashlib.sha256(data).hexdigest()}
                  for url, data in payloads.items()]
        release = {"tag_name": "v" + version, "draft": False, "prerelease": source.prerelease,
                   "target_commitish": "a" * 40, "assets": assets}
        return release, payloads, formula

    def verify(self, release, payloads, source=ENGINE):
        with patch.object(sync, "download", side_effect=lambda url, limit: payloads[url]), patch.object(sync, "checksum", side_effect=lambda url, limit: hashlib.sha256(payloads[url]).hexdigest()):
            return source.verified_formula(release)

    def test_engine_selects_stable_release_instead_of_historical_alphas(self):
        stable, payloads, formula = self.fixture(version="0.1.1")
        stable["prerelease"] = False
        alpha = dict(stable, tag_name="v0.1.0-alpha.39", prerelease=True)
        draft = dict(stable, tag_name="v0.1.2", draft=True)
        self.assertEqual(ENGINE.latest([alpha, draft, stable]), stable)
        self.assertEqual(self.verify(stable, payloads), formula)
        with self.assertRaisesRegex(ValueError, "Unsupported"):
            ENGINE.number(alpha["tag_name"])
        with self.assertRaisesRegex(ValueError, "published"):
            ENGINE.latest([alpha, draft])

    def test_installed_alpha_can_migrate_to_stable_without_weakening_version_guards(self):
        alpha = b'class InferenceEngine < Formula\n  version "0.1.0-alpha.39"\nend\n'
        stable = b'class InferenceEngine < Formula\n  version "0.1.1"\nend\n'
        self.assertTrue(ENGINE.needs_update(alpha, stable, "v0.1.1"))
        self.assertFalse(ENGINE.needs_update(stable, stable, "v0.1.1"))
        with self.assertRaisesRegex(ValueError, "downgrade"):
            ENGINE.needs_update(stable, b"older", "v0.1.0")
        with self.assertRaisesRegex(ValueError, "Unsupported"):
            ENGINE.needs_update(stable, alpha, "v0.1.0-alpha.39")

    def test_sync_retires_old_proposals_when_main_already_has_the_verified_release(self):
        release, _, formula = self.fixture(version="0.1.1")
        with patch.object(sync, "api", return_value=[release]), \
                patch.object(ENGINE, "verified_formula", return_value=formula), \
                patch.object(ENGINE, "install_formula", return_value=False), \
                patch.object(ENGINE, "propose") as propose, \
                patch.object(ENGINE, "retire_superseded") as retire, patch("builtins.print"):
            ENGINE.sync(True)
        propose.assert_not_called()
        retire.assert_called_once_with("v0.1.1")

    def test_local_sync_never_retires_remote_proposals(self):
        release, _, formula = self.fixture(version="0.1.1")
        with patch.object(sync, "api", return_value=[release]), \
                patch.object(ENGINE, "verified_formula", return_value=formula), \
                patch.object(ENGINE, "install_formula", return_value=False), \
                patch.object(ENGINE, "propose") as propose, \
                patch.object(ENGINE, "retire_superseded") as retire, patch("builtins.print"):
            ENGINE.sync(False)
        propose.assert_not_called()
        retire.assert_not_called()

    def test_stable_engine_proposal_retires_both_older_stable_and_alpha_proposals(self):
        writes = []
        pulls = [(1, "automation/inference-engine-0.1.0-alpha.39"),
                 (2, "automation/inference-engine-0.1.0"),
                 (3, "automation/inference-engine-0.1.1"),
                 (4, "automation/inference-engine-0.1.2"),
                 (5, "automation/dotenvage-0.8.56")]
        with patch.object(sync, "api", side_effect=self.publish_api(writes, open_pulls=pulls)):
            ENGINE.retire_superseded("v0.1.1")
        self.assertEqual([path for method, path, _ in writes if method == "PATCH"],
                         ["/repos/legra-ai/homebrew-tap/pulls/1", "/repos/legra-ai/homebrew-tap/pulls/2"])

    def test_scheduled_updates_propose_prs_and_installation_is_validated(self):
        workflow = (ROOT / '.github/workflows/sync-formulae.yml').read_text()
        self.assertIn('schedule:', workflow)
        self.assertIn('RELEASE_MERGER_APP_ID', workflow)
        self.assertIn('RELEASE_MERGER_APP_KEY', workflow)
        self.assertIn('scripts/sync-formula.py "$FORMULA" --propose', workflow)
        self.assertNotIn('git push', workflow)
        self.assertFalse((ROOT / '.github/workflows/sync-inference-engine.yml').exists())
        tests = (ROOT / '.github/workflows/test.yml').read_text()
        for name in sync.SOURCES:
            self.assertIn(name, workflow)
            self.assertIn(name, tests)
        self.assertIn('brew install "legra-ai/tap/$FORMULA"', tests)
        self.assertIn('brew test "legra-ai/tap/$FORMULA"', tests)
        self.assertIn('test_formula_sync.py', tests)
        self.assertIn('os: [macos-15, ubuntu-24.04, ubuntu-24.04-arm]', tests)
        self.assertIn('Homebrew/actions/setup-homebrew@', tests)
        self.assertIn('brew trust --tap legra-ai/tap', tests)

    def test_complete_release_checks_archives_manifests_checksums_and_formula(self):
        release, payloads, formula = self.fixture()
        self.assertEqual(self.verify(release, payloads), formula)

    def test_archive_identity_mismatch_is_fatal(self):
        release, payloads, _ = self.fixture()
        archive = next(url for url in payloads if url.endswith(".zip"))
        payloads[archive] += b"tampered"
        with self.assertRaisesRegex(ValueError, "checksum"):
            self.verify(release, payloads)

    def test_formula_cannot_point_to_a_different_release(self):
        release, payloads, _ = self.fixture()
        url = next(url for url in payloads if url.endswith(".rb"))
        payloads[url] = payloads[url].replace(b"0.1.14/", b"0.1.99/")
        next(asset for asset in release["assets"] if asset["name"].endswith(".rb"))["digest"] = "sha256:" + hashlib.sha256(payloads[url]).hexdigest()
        with self.assertRaisesRegex(ValueError, "formula"):
            self.verify(release, payloads)

    def test_mixed_source_revisions_are_rejected(self):
        release, payloads, _ = self.fixture()
        url = next(url for url in payloads if url.endswith(".json"))
        payloads[url] = payloads[url].replace(("a" * 40).encode(), ("c" * 40).encode())
        next(asset for asset in release["assets"] if asset["browser_download_url"] == url)["digest"] = "sha256:" + hashlib.sha256(payloads[url]).hexdigest()
        with self.assertRaisesRegex(ValueError, "revision"):
            self.verify(release, payloads)

    def test_manifest_revision_must_match_the_exact_release_target(self):
        release, payloads, _ = self.fixture()
        release["target_commitish"] = "c" * 40
        with self.assertRaisesRegex(ValueError, "revision"):
            self.verify(release, payloads)

    def test_api_writes_use_json_at_the_transport_boundary(self):
        with patch.object(sync, 'urlopen', return_value=io.BytesIO(b'{"ok": true}')) as request:
            self.assertEqual(sync.api('/graphql', {'query': 'test'}), {'ok': True})
        sent = request.call_args.args[0]
        self.assertEqual(sent.get_header('Content-type'), 'application/json')
        self.assertEqual(json.loads(sent.data), {'query': 'test'})

    def test_update_proposals_use_a_signed_commit_on_a_separate_branch(self):
        writes = []
        def api(path, body=None, method=None):
            if body is not None:
                writes.append((path, body))
            if path.endswith("/git/ref/heads/main"):
                return {"object": {"sha": "a" * 40}}
            if "/git/ref/heads/automation/" in path:
                return None
            if "/contents/Formula/" in path:
                return None
            if path == "/graphql" and "enablePullRequestAutoMerge" in body["query"]:
                return {"data": {"enablePullRequestAutoMerge": {"pullRequest": {"number": 1}}}}
            if path == "/graphql":
                return {"data": {"createCommitOnBranch": {"commit": {"oid": "b" * 40, "signature": {"isValid": True}}}}}
            if "/pulls?" in path:
                return []
            return {"html_url": "https://github.com/legra-ai/homebrew-tap/pull/1", "node_id": "PR_1", "number": 1, "head": {"sha": "b" * 40}}
        with patch.object(sync, "api", side_effect=api), patch('builtins.print'):
            ENGINE.propose(b"verified formula", "v0.1.14")
        ref = next(body for path, body in writes if path.endswith('/git/refs'))
        self.assertEqual(ref['ref'], 'refs/heads/automation/inference-engine-0.1.14')
        mutation = next(body for path, body in writes if path == '/graphql')
        self.assertEqual(mutation['variables']['input']['expectedHeadOid'], 'a' * 40)
        self.assertNotEqual(mutation['variables']['input']['branch']['branchName'], 'main')
        self.assertTrue(any(path.endswith('/pulls') for path, body in writes))

    def test_proposal_rechecks_main_before_creating_a_downgrade_branch(self):
        writes = []
        def api(path, body=None, method=None):
            if body is not None:
                writes.append(path)
            if path.endswith('/git/ref/heads/main'):
                return {"object": {"sha": "a" * 40}}
            if '/contents/Formula/' in path:
                return {"content": base64.b64encode(b'class InferenceEngine < Formula\n  version "0.1.16"\nend\n').decode()}
            return None
        with patch.object(sync, 'api', side_effect=api):
            with self.assertRaisesRegex(ValueError, 'downgrade'):
                ENGINE.propose(b'class InferenceEngine < Formula\n  version "0.1.15"\nend\n', 'v0.1.15')
        self.assertEqual(writes, [])

    def existing_branch_api(self, writes, partial=False, verified=True, extra_file=False):
        def api(path, body=None, method=None):
            if body is not None:
                writes.append(path)
            if path.endswith('/git/ref/heads/main'):
                return {"object": {"sha": "a" * 40}}
            if '/contents/Formula/' in path:
                if partial or path.endswith('?ref=' + 'a' * 40):
                    return None
                return {"content": base64.b64encode(b'verified formula').decode()}
            if '/git/ref/heads/automation/' in path:
                return {"object": {"sha": ('a' if partial else 'b') * 40}}
            if path == '/graphql' and 'enablePullRequestAutoMerge' in body['query']:
                return {"data": {"enablePullRequestAutoMerge": {"pullRequest": {"number": 1}}}}
            if path == '/graphql':
                return {"data": {"createCommitOnBranch": {"commit": {"oid": "b" * 40, "signature": {"isValid": True}}}}}
            if '/git/commits/' in path:
                return {"verification": {"verified": verified}}
            if '/compare/' in path:
                files = [{"filename": "Formula/inference-engine.rb", "status": "added"}]
                if extra_file:
                    files.append({"filename": "README.md", "status": "modified"})
                return {"files": files}
            if '/pulls?' in path:
                return []
            return {"html_url": "https://github.com/legra-ai/homebrew-tap/pull/1", "node_id": "PR_1", "number": 1, "head": {"sha": "b" * 40}}
        return api

    def test_interrupted_branch_creation_resumes_with_the_expected_head_guard(self):
        writes = []
        with patch.object(sync, 'api', side_effect=self.existing_branch_api(writes, partial=True)), patch('builtins.print'):
            ENGINE.propose(b'verified formula', 'v0.1.14')
        self.assertIn('/graphql', writes)
        self.assertFalse(any(path.endswith('/git/refs') for path in writes))

    def test_existing_unverified_branch_cannot_bypass_the_signature_guard(self):
        writes = []
        with patch.object(sync, 'api', side_effect=self.existing_branch_api(writes, verified=False)):
            with self.assertRaisesRegex(ValueError, 'verified'):
                ENGINE.propose(b'verified formula', 'v0.1.14')
        self.assertEqual(writes, [])

    def test_existing_branch_with_unrelated_changes_is_not_proposed(self):
        writes = []
        with patch.object(sync, 'api', side_effect=self.existing_branch_api(writes, extra_file=True)):
            with self.assertRaisesRegex(ValueError, 'unrelated'):
                ENGINE.propose(b'verified formula', 'v0.1.14')
        self.assertEqual(writes, [])

    def test_existing_verified_formula_only_branch_can_be_proposed(self):
        writes = []
        with patch.object(sync, 'api', side_effect=self.existing_branch_api(writes)), patch('builtins.print'):
            ENGINE.propose(b'verified formula', 'v0.1.14')
        self.assertEqual(writes, ['/repos/legra-ai/homebrew-tap/pulls', '/graphql'])

    def test_unverified_commit_cannot_be_proposed_for_review(self):
        writes = []
        def api(path, body=None, method=None):
            if body is not None:
                writes.append(path)
            if path.endswith('/git/ref/heads/main'):
                return {"object": {"sha": "a" * 40}}
            if '/git/ref/heads/automation/' in path:
                return None
            if '/contents/Formula/' in path:
                return None
            if path == '/graphql':
                return {"data": {"createCommitOnBranch": {"commit": {"oid": "b" * 40, "signature": {"isValid": False}}}}}
            return {}
        with patch.object(sync, 'api', side_effect=api):
            with self.assertRaisesRegex(ValueError, 'verified'):
                ENGINE.propose(b'verified formula', 'v0.1.14')
        self.assertFalse(any(path.endswith('/pulls') for path in writes))

    def test_unpublished_and_incomplete_latest_release_never_fall_back(self):
        release, payloads, _ = self.fixture()
        draft = copy.deepcopy(release)
        draft["draft"] = True
        draft["tag_name"] = "v0.1.15"
        self.assertEqual(ENGINE.latest([draft, release]), release)
        release["assets"] = []
        with self.assertRaisesRegex(ValueError, "asset"):
            self.verify(release, payloads)

    def test_untrusted_download_urls_and_duplicate_assets_are_rejected(self):
        for mutation in ("url", "duplicate"):
            release, payloads, _ = self.fixture()
            if mutation == "url":
                release["assets"][0]["browser_download_url"] = "https://example.com/replacement"
            else:
                release["assets"].append(release["assets"][0])
            with self.assertRaisesRegex(ValueError, "asset"):
                self.verify(release, payloads)

    def test_sync_is_idempotent_but_cannot_downgrade_or_rewrite_a_version(self):
        release, _, formula = self.fixture()
        with tempfile.TemporaryDirectory() as d:
            path = Path(d) / "inference-engine.rb"
            self.assertTrue(ENGINE.install_formula(path, formula, release["tag_name"]))
            self.assertEqual(path.stat().st_mode & 0o777, 0o644)
            self.assertFalse(ENGINE.install_formula(path, formula, release["tag_name"]))
            with self.assertRaisesRegex(ValueError, "version"):
                ENGINE.install_formula(path, formula + b"# different", release["tag_name"])
            with self.assertRaisesRegex(ValueError, "downgrade"):
                ENGINE.install_formula(path, formula, "v0.1.13")

    def publish_api(self, writes, merge_error=None, open_pulls=()):
        def api(path, body=None, method=None):
            if body is not None:
                writes.append((method or 'POST', path, body))
            if path == '/graphql':
                if merge_error:
                    return {"errors": [{"message": merge_error}]}
                return {"data": {"enablePullRequestAutoMerge": {"pullRequest": {"number": 9}}}}
            if '/pulls?state=open' in path:
                return [{"number": n, "head": {"ref": ref}} for n, ref in open_pulls]
            return {}
        return api

    def test_formula_pull_requests_merge_themselves_once_checks_pass(self):
        writes = []
        pull = {"node_id": "PR_9", "number": 9, "head": {"sha": "c" * 40}}
        with patch.object(sync, 'api', side_effect=self.publish_api(writes)):
            sync.publish(pull)
        (method, path, body), = writes
        self.assertEqual((method, path), ('POST', '/graphql'))
        self.assertIn('mergeMethod:SQUASH', body['query'])
        self.assertEqual(body['variables'], {"id": "PR_9"})

    def test_a_pull_request_whose_checks_already_passed_is_merged_now(self):
        writes = []
        pull = {"node_id": "PR_9", "number": 9, "head": {"sha": "c" * 40}}
        api = self.publish_api(writes, merge_error="Pull request is in clean status")
        with patch.object(sync, 'api', side_effect=api):
            sync.publish(pull)
        self.assertEqual(writes[-1], ('PUT', '/repos/legra-ai/homebrew-tap/pulls/9/merge',
                                      {"merge_method": "squash", "sha": "c" * 40}))

    def test_other_auto_merge_failures_are_fatal(self):
        pull = {"node_id": "PR_9", "number": 9, "head": {"sha": "c" * 40}}
        with patch.object(sync, 'api', side_effect=self.publish_api([], merge_error="Resource not accessible")):
            with self.assertRaisesRegex(ValueError, 'auto-merge'):
                sync.publish(pull)

    def test_older_formula_proposals_are_closed_and_others_left_alone(self):
        writes = []
        open_pulls = [(73, 'automation/inference-engine-0.1.25'),
                      (78, 'automation/inference-engine-0.1.32'),
                      (79, 'automation/inference-engine-0.1.33'),
                      (75, 'ci/grapharch')]
        with patch.object(sync, 'api', side_effect=self.publish_api(writes, open_pulls=open_pulls)):
            ENGINE.retire_superseded('v0.1.32')
        closed = [path for method, path, body in writes if method == 'PATCH']
        self.assertEqual(closed, ['/repos/legra-ai/homebrew-tap/pulls/73'])
        self.assertTrue(any(path.endswith('/issues/73/comments') for _, path, _ in writes))

    def test_stable_dotenvage_release_is_verified_like_any_other(self):
        release, payloads, formula = self.fixture(DOTENVAGE, "0.8.55")
        self.assertEqual(self.verify(release, payloads, DOTENVAGE), formula)
        self.assertTrue(all(url.startswith("https://github.com/legra-ai/dotenvage/releases/download/v0.8.55/")
                            for url in payloads))

    def test_dotenvage_formula_must_name_its_own_class(self):
        release, payloads, _ = self.fixture(DOTENVAGE, "0.8.55")
        url = next(url for url in payloads if url.endswith(".rb"))
        payloads[url] = payloads[url].replace(b"class Dotenvage", b"class InferenceEngine")
        next(asset for asset in release["assets"] if asset["name"].endswith(".rb"))["digest"] = "sha256:" + hashlib.sha256(payloads[url]).hexdigest()
        with self.assertRaisesRegex(ValueError, "formula"):
            self.verify(release, payloads, DOTENVAGE)

    def test_dotenvage_takes_only_stable_releases_in_semantic_order(self):
        older, _, _ = self.fixture(DOTENVAGE, "0.8.9")
        newer, _, _ = self.fixture(DOTENVAGE, "0.8.55")
        pre = copy.deepcopy(newer)
        pre["tag_name"], pre["prerelease"] = "v0.9.0", True
        self.assertEqual(DOTENVAGE.latest([older, pre, newer]), newer)
        with self.assertRaisesRegex(ValueError, "published"):
            self.verify(pre, {}, DOTENVAGE)
        with self.assertRaisesRegex(ValueError, "Unsupported"):
            DOTENVAGE.number("v0.8.55-alpha.1")

    def test_dotenvage_cannot_be_downgraded(self):
        current = b'class Dotenvage < Formula\n  version "0.8.55"\nend\n'
        with self.assertRaisesRegex(ValueError, "downgrade"):
            DOTENVAGE.needs_update(current, b'class Dotenvage < Formula\n  version "0.8.9"\nend\n', "v0.8.9")
        self.assertTrue(DOTENVAGE.needs_update(current, b"newer", "v0.8.56"))

    def test_superseded_proposals_are_retired_per_formula(self):
        writes = []
        open_pulls = [(80, 'automation/dotenvage-0.8.54'),
                      (81, 'automation/dotenvage-0.8.56'),
                      (82, 'automation/inference-engine-0.1.1')]
        with patch.object(sync, 'api', side_effect=self.publish_api(writes, open_pulls=open_pulls)):
            DOTENVAGE.retire_superseded('v0.8.55')
        closed = [path for method, path, body in writes if method == 'PATCH']
        self.assertEqual(closed, ['/repos/legra-ai/homebrew-tap/pulls/80'])


if __name__ == "__main__":
    unittest.main()
