# Legra Homebrew tap

[![Website](https://img.shields.io/badge/website-legra.ai-0a7ea4)](https://legra.ai)
[![Homebrew Tap](https://img.shields.io/badge/homebrew-legra--ai%2Ftap-2e7d32)](https://github.com/legra-ai/homebrew-tap)
[![License: MIT](https://img.shields.io/badge/license-MIT-yellow.svg)](./LICENSE)

Homebrew formulae maintained by Legra.

## Install Legra on macOS

```bash
brew install --cask legra-ai/tap/legra
```

The cask runs Legra's macOS package. After administrator authorization,
the package installs the CLI and daemon binaries and automatically registers and
starts the host, gateway, custodian, and worker as system LaunchDaemons. They run
at boot without requiring a user to log in. The licensor binary is included for
operators, but the licensor service is not installed.

## Install dotenvage

```bash
brew install legra-ai/tap/dotenvage
```

## Install inference-engine

```bash
brew install legra-ai/tap/inference-engine
```

## Install owl-profile-validator

```bash
brew install legra-ai/tap/owl-profile-validator
```

These formulae install the standalone Rust executable on Apple silicon macOS and
Linux x64/ARM64. See the [inference-engine installation guide](https://legra-ai.github.io/inference-engine/install/),
the [dotenvage installation guide](https://github.com/legra-ai/dotenvage/blob/main/docs/installation.md)
and the [owl-profile-validator installation guide](https://legra-ai.github.io/owl-profile-validator/command-line/install/)
for platform requirements and other installation methods.

## How formula updates arrive

Each upstream release attaches `<formula>.rb`, rendered with the checksums of
its archives, beside a JSON identity manifest and SHA-256 file per archive.
[Sync formulae](.github/workflows/sync-formulae.yml) runs hourly, or on a
`repository_dispatch` of type `sync-formulae`. It verifies each latest release's
source revision, archive bytes, GitHub asset digests and SHA-256 files before
opening a signed update PR, which merges itself once the Homebrew installation
tests pass. The updater never writes `main`. All projects select published stable
`major.minor.patch` releases. Historical inference-engine alphas are recognized
only to upgrade an existing formula and retire superseded proposals; they are
never selected for new updates.

To add a formula, have its release attach those assets and add a
`FormulaSource` to [`scripts/sync-formula.py`](scripts/sync-formula.py) and the
formula to both workflow matrices.

## Upgrade

```bash
brew upgrade legra-ai/tap/<formula>
```

## License

This tap repository and its formula code are licensed under MIT. Software
distributed by each formula remains separately licensed.
