extension Homebrew {
    public enum macOS: Swift.String, Sendable, Equatable, CaseIterable {
        case sonoma
        case sequoia
        case tahoe
        case goldenGate = "golden_gate"
    }
}

extension Homebrew.macOS {
    public init?(version: Swift.String) {
        switch version.split(separator: ".").first {
        case "27": self = .goldenGate
        case "26": self = .tahoe
        case "15": self = .sequoia
        case "14": self = .sonoma
        default: return nil
        }
    }
}
