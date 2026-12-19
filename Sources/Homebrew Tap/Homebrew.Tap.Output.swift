import Homebrew

extension Homebrew.Tap {
    struct Output {
        let succeeded: Swift.Bool
        let output: Swift.String
        let error: Swift.String
    }
}
