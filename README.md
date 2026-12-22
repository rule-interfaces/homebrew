# homebrew

Homebrew casks and taps, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/homebrew", branch: "main")`
- `.product(name: "Homebrew", package: "homebrew")`
- `.product(name: "Homebrew Tap", package: "homebrew")`
- `.product(name: "Homebrew Release", package: "homebrew")`

## Products

- `Homebrew` (library)
- `Homebrew Tap` (library)
- `Homebrew Release` (library)

## Traits

- `Release`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Homebrew

- `Homebrew` (enum)
- `Homebrew.Cask` (struct)
- `Homebrew.Cask.Download` (struct)
- `Homebrew.Cask.Livecheck` (struct)
- `Homebrew.Cask.Platform` (enum)
- `Homebrew.Cask.Zap` (struct)

### Homebrew_Tap

- `Homebrew.Tap` (struct)
- `Homebrew.Tap.Failure` (struct)
