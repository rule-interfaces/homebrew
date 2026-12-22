public import Homebrew

extension Homebrew.Tap {
    public struct Failure: Swift.Error, Sendable, Equatable, CustomStringConvertible {
        public let description: Swift.String

        public init(_ description: Swift.String) {
            self.description = description
        }
    }
}

extension Homebrew.Tap.Failure: Swift.Hashable {}
