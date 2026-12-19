public import Version

extension Homebrew.Cask {
    public enum Platform: Swift.String, Sendable, Equatable, CaseIterable {
        case sonoma
        case sequoia
        case tahoe
        case goldenGate = "golden_gate"
    }
}

extension Homebrew.Cask.Platform {
    public init?(version: Version.Tools) {
        switch version.major.underlying {
        case 27: self = .goldenGate
        case 26: self = .tahoe
        case 15: self = .sequoia
        case 14: self = .sonoma
        default: return nil
        }
    }
}

extension Homebrew.Cask.Platform: Swift.CustomStringConvertible {
    public var description: Swift.String { rawValue }
}
