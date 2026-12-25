# homebrew

Homebrew casks and taps, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/homebrew", branch: "main")`
- `.product(name: "Homebrew", package: "homebrew")`
- `.product(name: "Homebrew Tap", package: "homebrew")`
- `.product(name: "Homebrew Release", package: "homebrew")`, which needs `traits: ["Release"]` on the `.package` line

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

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
