# OpenMarch Homebrew Tap

Official Homebrew tap for [OpenMarch](https://openmarch.com/), free and open-source drill writing software for the marching arts.

## Install

```sh
brew install --cask openmarch/tap/openmarch
```

Using the full cask name (`openmarch/tap/openmarch`) taps this repository and trusts only the OpenMarch cask.

## Update

OpenMarch checks for updates automatically in the app. You can also upgrade through Homebrew when a newer version is available here:

```sh
brew upgrade --cask openmarch/tap/openmarch
```

Homebrew skips upgrading when your installed copy is already on the same or a newer version. Set `HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS=1` if you want `brew upgrade` to leave updates entirely to OpenMarch.

## Uninstall

```sh
brew uninstall --cask openmarch/tap/openmarch
```

To also move OpenMarch's caches, preferences, and application support folder to the macOS Trash:

```sh
brew uninstall --zap --cask openmarch/tap/openmarch
```
