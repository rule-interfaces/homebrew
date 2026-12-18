#if Release
    public import Homebrew
    public import Homebrew_Tap
    public import Release_App

    extension Release.App.Cask {
        public static func homebrew(_ tap: Homebrew.Tap) -> Self {
            Self(
                ready: { _ in tap.ready() },
                render: { input in input.entry.homebrew.map(\.description) },
                publish: { input throws(Release.App.Failure) in
                    do throws(Homebrew.Tap.Failure) {
                        try tap.publish(input.cask, as: input.identifier)
                    } catch {
                        throw .init("\(error)")
                    }
                }
            )
        }
    }

    extension Release.App.Cask.Entry {
        public var homebrew: Homebrew.Cask? {
            guard let macOS = Homebrew.macOS(version: requirements.minimum) else { return nil }
            let app = build.app
            return Homebrew.Cask(
                token: app.identifier,
                version: "\(build.version)",
                sha256: sha256,
                download: .init(base: direct.site.url, file: app.name, query: direct.site.homebrew),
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
