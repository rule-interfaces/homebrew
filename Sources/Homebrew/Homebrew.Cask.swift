public import IETF_RFC_3986
public import NIST_FIPS_180
import Product_Macro
public import Version

extension Homebrew {
    @Memberwise
    public struct Cask: Sendable, Equatable {
        public let token: Swift.String

        public let version: Version.Tools

        public let sha256: NIST.FIPS.`180`.Digest

        public let download: Download

        public let name: Swift.String

        public let summary: Swift.String

        public let homepage: IETF.RFC.`3986`.URI

        public let livecheck: Livecheck

        public let macOS: Homebrew.Cask.Platform

        public let silicon: Swift.Bool

        public let app: Swift.String

        public let binary: Swift.String

        public let quit: Swift.String

        public let zap: Zap
    }
}

extension Homebrew.Cask: Swift.Hashable {}
