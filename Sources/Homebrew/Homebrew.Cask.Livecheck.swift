extension Homebrew.Cask {
    public struct Livecheck: Sendable, Equatable {
        public let feed: Swift.String

        public init(feed: Swift.String) {
            self.feed = feed
        }
    }
}

extension Homebrew.Cask.Livecheck: Swift.Hashable {}
