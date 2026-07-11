# homebrew-deep-switch

Homebrew tap for [**Deep Switch**](https://github.com/skyedolyn-sys/deep-switch) — a one-click menu-bar utility to swap AI providers for the Deep Code CLI.

## Install

```bash
brew install --cask skyedolyn-sys/deep-switch/deep-switch
```

That's it. The cask clears the macOS quarantine attribute automatically, so the unsigned build launches without the right-click → Open workaround.

> **Apple Silicon only.** The v0.1.0 release ships an `aarch64` DMG; Intel Macs are not supported by this cask. Build from source if you need x86_64.

## Upgrade

```bash
brew upgrade --cask deep-switch
```

## Uninstall

```bash
brew uninstall --cask deep-switch
# also remove local config (~/.deep-switch) and app support files:
brew uninstall --cask --zap deep-switch
```

## Updating this tap (maintainer)

On a new release `vX.Y.Z`, update in `Casks/deep-switch.rb`:

1. `version "X.Y.Z"`
2. `sha256 "<sha256 of deep-switch_X.Y.Z_aarch64.dmg>"`

```bash
# one-liner to compute the new sha256:
curl -sL "https://github.com/skyedolyn-sys/deep-switch/releases/download/vX.Y.Z/deep-switch_X.Y.Z_aarch64.dmg" | shasum -a 256
```
