public import IETF_RFC_3986
public import NIST_FIPS_180_4
public import Version

extension Homebrew {
    public struct Cask: Sendable, Equatable {
        public let token: Swift.String

        public let version: Version.Tools

        public let sha256: NIST.FIPS.`180`.`4`.Digest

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

        public init(
            token: Swift.String,
            version: Version.Tools,
            sha256: NIST.FIPS.`180`.`4`.Digest,
            download: Download,
            name: Swift.String,
            summary: Swift.String,
            homepage: IETF.RFC.`3986`.URI,
            livecheck: Livecheck,
            macOS: Homebrew.Cask.Platform,
            silicon: Swift.Bool,
            app: Swift.String,
            binary: Swift.String,
            quit: Swift.String,
            zap: Zap
        ) {
            self.token = token
            self.version = version
            self.sha256 = sha256
            self.download = download
            self.name = name
            self.summary = summary
            self.homepage = homepage
            self.livecheck = livecheck
            self.macOS = macOS
            self.silicon = silicon
            self.app = app
            self.binary = binary
            self.quit = quit
            self.zap = zap
        }
    }
}

extension Homebrew.Cask: Swift.Hashable {}
