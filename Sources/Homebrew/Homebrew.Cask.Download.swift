public import IETF_RFC_3986

extension Homebrew.Cask {
    public struct Download: Sendable, Equatable {
        public let base: IETF.RFC.`3986`.URI

        public let stem: Swift.String

        public let query: Swift.String

        public init(base: IETF.RFC.`3986`.URI, stem: Swift.String, query: Swift.String = "") {
            self.base = base
            self.stem = stem
            self.query = query
        }
    }
}

extension Homebrew.Cask.Download: Swift.Hashable {}
