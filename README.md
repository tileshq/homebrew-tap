# tileshq/homebrew-tap

Homebrew formulae for [Tiles](https://github.com/tileshq/tiles).

## Install

On macOS, Apple Silicon or Intel:

```sh
brew install tileshq/tap/tiles
tiles setup
```

`tiles setup` finds the coding tools on your `PATH` and asks once before it changes anything.

Starting with v0.3.1, releases attach prebuilt macOS bottles (Apple Silicon and Intel) so Homebrew pours a bottle without requiring Xcode Command Line Tools. Releases without bottle entries fall back to the release tarball.

## Update

```sh
brew upgrade tiles
```

Existing installs switch to prebuilt bottles automatically on `brew upgrade tiles` once a bottled release is published, with no migration step.

## Uninstall

```sh
brew uninstall tiles
```
