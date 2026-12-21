import NIST_FIPS_180_4_Digest

extension Homebrew.Cask: Swift.CustomStringConvertible {
    public var description: Swift.String {
        let arch = silicon ? "\n  depends_on arch: :arm64" : ""
        let trash = zap.trash.map { "        \"\($0)\",\n" }.joined()
        return """
            cask "\(token)" do
              version "\(version)"
              sha256 "\(sha256.hex)"

              url "\(download.base)/\(download.stem)-#{version}.zip\(download.query)"
              name "\(name)"
              desc "\(summary)"
              homepage "\(homepage)"

              livecheck do
                url "\(livecheck.feed)"
                strategy :sparkle, &:short_version
              end

              auto_updates true
              depends_on macos: :\(macOS)\(arch)

              app "\(app).app"
              binary "#{appdir}/\(app).app/\(binary)"

              uninstall quit: "\(quit)"

              zap script: {
                    executable:   "/usr/bin/security",
                    args:         ["delete-generic-password", "-s", "\(zap.keychain)", "-a", "license"],
                    must_succeed: false,
                  },
                  trash:  [
            \(trash)      ]
            end

            """
    }
}
