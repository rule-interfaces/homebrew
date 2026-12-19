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
#endif
