# homebrew

Use this package when a program writes a Homebrew cask for its app and publishes it to a tap, and you want the cask as one typed value. `Homebrew.Cask` holds the fields of a cask: token, version, SHA-256 digest, download, name, summary, homepage, livecheck feed, macOS platform, silicon, app, binary, quit and zap. Its `description` prints the cask as Ruby text. `Homebrew.Tap`, in the product `Homebrew Tap`, is a checkout of a tap: it writes `Casks/<token>.rb`, commits it and pushes it, over `Process.Running` and `File.System.Writing` that the caller gives it. `Homebrew.Tap.ready()` says why a tap cannot be published to. `Release.App.Cask.homebrew(_:)`, in the product `Homebrew Release` with the trait `Release`, is the answer of this package to the cask contract of an app's release in [release](https://github.com/rule-codes/release).

## Laws

- `Homebrew.Cask` prints one cask file. The same value prints the same text.
- `Homebrew.Tap.publish(_:as:)` writes the cask to `Casks/<token>.rb`, adds it and pushes it. It commits only when the file changed, with the message `<token> <version>`. A token that is not a valid path name throws `Homebrew.Tap.Failure`.
- `Homebrew.Tap.ready()` is `nil` when the tap's working tree is clean, and else a line that says the tap is missing or dirty.
- A git command that fails throws `Homebrew.Tap.Failure` with the last 15 lines of its output.

## Licence

Building the package gives a work under the AGPL 3.0 or rule.codes' commercial licence.
