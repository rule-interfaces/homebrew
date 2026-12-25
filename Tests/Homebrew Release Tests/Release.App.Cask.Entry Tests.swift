#if Release
    import File_System
    import File_System_Interface
    import Homebrew_Release
    import Process
    import Process_Interface
    import Testing

    @Suite
    struct `Release.App.Cask.Entry Tests` {
        static func entry(minimum: Swift.String = "27.2") throws -> Release.App.Cask.Entry {
            let site = try IETF.RFC.`3986`.URI("https://example.com/example")
            let direct = try Release.App.Direct(
                identifier: "example",
                name: "Example",
                sandbox: .off,
                keychain: "com.example.licensing.example",
                zap: ["~/Library/Application Support/Example"],
                site: .init(
                    url: site,
                    downloads: "public/example",
                    product: "Sources/Example.md",
                    pages: ["Sources/index.md"],
                    requirements: "Sources/example/requirements.json",
                    claims: "Sources/example/claims.toml",
                    notices: "Sources/example/acknowledgements.md",
                    homebrew: "?ref=homebrew"
                )
            )
            let app = try Release.App(
                identifier: "example",
                name: "Example",
                team: "TEAM000000",
                distribution: .direct(direct),
                bundle: "com.example.app",
                summary: "An example."
            )
            let version = try #require(Version.Tools(parsing: "1.0"))
            let day = try #require(ISO.`8601`.`1`.CalendarDate(extended: "2026-11-01"))
            let build = try #require(Release.App.Build(app: app, version: version, day: day))
            let digest = try #require(NIST.FIPS.`180`.Digest(hex: Swift.String(repeating: "ab", count: 32)))
            return .init(build: build, direct: direct, sha256: digest, requirements: .init(minimum: minimum, architectures: ["arm64"]))
        }

        @Test
        func `an entry becomes the cask of its app`() throws {
            let cask = try #require(try Self.entry().homebrew)
            #expect(cask.token == "example")
            #expect(cask.macOS == .goldenGate)
            #expect(cask.silicon)
            #expect(cask.description.contains("url \"https://example.com/example/Example-#{version}.zip?ref=homebrew\""))
            #expect(cask.description.contains("uninstall quit: \"com.example.app\""))
        }

        @Test
        func `a deployment target Homebrew does not name gives no cask`() throws {
            #expect(try Self.entry(minimum: "12.0").homebrew == nil)
        }

        @Test
        func `the tap answers the release's cask contract`() throws {
            let cask = Release.App.Cask.homebrew(
                Homebrew.Tap(
                    directory: "/tap",
                    running: .init { input in
                        let pushes = Array(input.configuration.arguments.dropFirst()).prefix(2) == ["git", "push"]
                        return .init(status: .exited(code: pushes ? 1 : 0))
                    },
                    writing: .init(write: { _ in }, delete: { _ in }, copy: { _ in }, move: { _ in }),
                    path: ["/usr/bin"]
                )
            )
            let entry = try Self.entry()
            #expect(cask.ready() == nil)
            #expect(cask.render(entry) == entry.homebrew?.description)
            #expect(cask.render(try Self.entry(minimum: "12.0")) == nil)
            #expect(throws: Release.App.Failure("git push -q failed\n")) {
                try cask.publish("cask \"example\" do\nend\n", as: "example")
            }
        }
    }
#endif
