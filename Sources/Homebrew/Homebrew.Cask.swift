public import FIPS_180_4_Digest
public import IETF_RFC_3986

extension Homebrew {
    public struct Cask: Sendable, Equatable {
        public let token: Swift.String

        public let version: Swift.String

        public let sha256: NIST.FIPS.`180`.`4`.Digest

        public let download: Download

        public let name: Swift.String

        public let summary: Swift.String

        public let homepage: IETF.RFC.`3986`.URI

        public let livecheck: Livecheck

        public let macOS: Homebrew.macOS

        public let silicon: Swift.Bool

        public let app: Swift.String

        public let binary: Swift.String

        public let quit: Swift.String

        public let zap: Zap

        public init(
            token: Swift.String,
            version: Swift.String,
            sha256: NIST.FIPS.`180`.`4`.Digest,
            download: Download,
            name: Swift.String,
            summary: Swift.String,
            homepage: IETF.RFC.`3986`.URI,
            livecheck: Livecheck,
            macOS: Homebrew.macOS,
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

extension Homebrew.Cask {
    public struct Download: Sendable, Equatable {
        public let base: IETF.RFC.`3986`.URI

        public let file: Swift.String

        public let query: Swift.String

        public init(base: IETF.RFC.`3986`.URI, file: Swift.String, query: Swift.String = "") {
            self.base = base
            self.file = file
            self.query = query
        }
    }

    public struct Livecheck: Sendable, Equatable {
        public let feed: Swift.String

        public init(feed: Swift.String) {
            self.feed = feed
        }
    }

    public struct Zap: Sendable, Equatable {
        public let keychain: Swift.String

        public let trash: [Swift.String]

        public init(keychain: Swift.String, trash: [Swift.String]) {
            self.keychain = keychain
            self.trash = trash
        }
    }
}
