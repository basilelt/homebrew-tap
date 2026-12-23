# Homebrew tap for Overseer

[Overseer](https://github.com/basilelt/overseer) runs and supervises your AI coding agents side by side.

```sh
brew tap basilelt/tap
brew install --cask overseer   # desktop app (macOS)
brew install overseer          # daemon and CLI (macOS, Linux)
```

The formula and cask are updated automatically by each Overseer release.

## mistral-vibe for Intel Macs

```sh
brew install basilelt/tap/mistral-vibe
```

[mistral-vibe](https://github.com/mistralai/mistral-vibe) for macOS x86_64, built every Monday by `.github/workflows/build-vibe-intel.yml` when PyPI has a new version. The release bundles a standalone Python and all wheels, so installing needs no compiler and no other formula.
