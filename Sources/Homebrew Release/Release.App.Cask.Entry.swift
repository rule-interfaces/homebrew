#if Release
    public import Homebrew
    public import Release_App
    import Version

    extension Release.App.Cask.Entry {
        public var homebrew: Homebrew.Cask? {
            guard let minimum = Version.Tools(parsing: requirements.minimum),
                let macOS = Homebrew.Cask.Platform(version: minimum)
            else { return nil }
            let app = build.app
            return Homebrew.Cask(
                token: app.identifier,
                version: build.version,
                sha256: sha256,
                download: .init(base: direct.site.url, stem: app.name, query: direct.site.homebrew),
                name: app.name,
                summary: app.summary,
                homepage: direct.site.url,
                livecheck: .init(feed: direct.site.feed),
                macOS: macOS,
                silicon: requirements.silicon,
                app: app.name,
                binary: "\(direct.helper)",
                quit: app.bundle,
                zap: .init(keychain: direct.keychain, trash: direct.zap)
            )
        }
    }
#endif
