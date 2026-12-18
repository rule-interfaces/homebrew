import FIPS_180_4_Digest
import Homebrew
import IETF_RFC_3986
import Testing

@Suite
struct `Homebrew.Cask Tests` {
    static func cask(macOS: Homebrew.macOS = .goldenGate, silicon: Bool = true) throws -> Homebrew.Cask {
        let site = try IETF.RFC.`3986`.URI("https://example.com/example")
        return Homebrew.Cask(
            token: "example",
            version: "1.2.3",
            sha256: try #require(NIST.FIPS.`180`.`4`.Digest(hex: String(repeating: "ab", count: 32))),
            download: .init(base: site, file: "Example", query: "?ref=homebrew"),
            name: "Example",
            summary: "An example.",
            homepage: site,
            livecheck: .init(feed: "https://example.com/example/appcast.xml"),
            macOS: macOS,
            silicon: silicon,
            app: "Example",
            binary: "Contents/Helpers/example",
            quit: "com.example.example",
            zap: .init(keychain: "com.example.licensing.example", trash: ["~/Library/Application Support/Example"])
        )
    }

    @Test
    func `the cask follows the deployment target and updates from the appcast`() throws {
        let text = try Self.cask().description
        #expect(text.contains("depends_on macos: :golden_gate\n  depends_on arch: :arm64\n"))
        #expect(text.contains("url \"https://example.com/example/appcast.xml\"\n    strategy :sparkle, &:short_version"))
        #expect(text.contains("auto_updates true"))
        #expect(text.contains("  binary \"#{appdir}/Example.app/Contents/Helpers/example\"\n"))
        #expect(text.contains("  url \"https://example.com/example/Example-#{version}.zip?ref=homebrew\"\n"))
        #expect(text.contains("        \"~/Library/Application Support/Example\",\n"))
        #expect(text.contains("  uninstall quit: \"com.example.example\"\n"))
    }

    @Test
    func `a universal build names no architecture`() throws {
        #expect(!(try Self.cask(silicon: false).description.contains("depends_on arch")))
    }

    @Test
    func `a deployment target names its macOS, and an unknown one names none`() {
        #expect(Homebrew.macOS(version: "27.2") == .goldenGate)
        #expect(Homebrew.macOS(version: "15.0") == .sequoia)
        #expect(Homebrew.macOS(version: "12.0") == nil)
    }
}
