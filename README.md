# Homebrew tap for Overseer

[Overseer](https://github.com/basilelt/overseer) runs and supervises your AI coding agents side by side.

```sh
brew tap basilelt/tap
brew install --cask overseer   # desktop app (macOS)
brew install overseer          # daemon and CLI (macOS, Linux)
```

The formula and cask are updated automatically by each Overseer release.

## mistral-vibe for Intel Macs

`.github/workflows/build-vibe-intel.yml` builds mistral-vibe and all its dependencies as macOS x86_64 wheels every Monday, and publishes them as a `vibe-X.Y.Z` release when PyPI has a new version. Install them with:

```sh
./scripts/install-vibe-intel.sh            # latest
./scripts/install-vibe-intel.sh 1.2.3      # specific version
```

Requires `gh` and `uv`.
