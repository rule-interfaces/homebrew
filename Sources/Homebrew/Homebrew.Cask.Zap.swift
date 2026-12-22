extension Homebrew.Cask {
    public struct Zap: Sendable, Equatable {
        public let keychain: Swift.String

        public let trash: [Swift.String]

        public init(keychain: Swift.String, trash: [Swift.String]) {
            self.keychain = keychain
            self.trash = trash
        }
    }
}

extension Homebrew.Cask.Zap: Swift.Hashable {}
