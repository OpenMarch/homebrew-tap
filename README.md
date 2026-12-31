# OpenMarch Homebrew Tap

Official Homebrew tap for [OpenMarch](https://openmarch.com/), free and open-source drill writing software for the marching arts.

## Install

```sh
brew install --cask openmarch/tap/openmarch
```

Using the full cask name (`openmarch/tap/openmarch`) taps this repository and trusts only the OpenMarch cask.

## Update

OpenMarch checks for updates automatically in the app. To force Homebrew to install the latest version from this tap instead:

```sh
brew upgrade --cask --greedy openmarch/tap/openmarch
```

## Uninstall

```sh
brew uninstall --cask openmarch/tap/openmarch
```

To also move OpenMarch's caches, preferences, and application support folder to the macOS Trash:

```sh
brew uninstall --zap --cask openmarch/tap/openmarch
```
