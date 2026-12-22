import File_System
import File_System_Interface
import Homebrew
import Homebrew_Tap
import Path
import Process
import Process_Interface
import Synchronization
import Testing

@Suite
struct `Homebrew.Tap Tests` {
    final class Log: Sendable {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let commands = Mutex<[[Swift.String]]>([])
    }

    static func tap(_ log: Log, dirty: Bool = false, staged: Bool = true) -> Homebrew.Tap {
        Homebrew.Tap(
            directory: "/tap",
            running: .init { input in
                let arguments = Array(input.configuration.arguments.dropFirst())
                log.commands.withLock { $0.append(arguments) }
                switch arguments.prefix(2).joined(separator: " ") {
                case "git status": return .init(status: .exited(code: 0), stdout: Array((dirty ? " M x" : "").utf8))
                case "git diff": return .init(status: .exited(code: staged ? 1 : 0))
                default: return .init(status: .exited(code: 0))
                }
            },
            writing: .init(
                write: { _ in },
                delete: { _ in },
                copy: { _ in },
                move: { _ in }
            ),
            path: ["/usr/bin"]
        )
    }

    @Test
    func `a clean tap is ready and a dirty one names itself`() {
        #expect(Self.tap(Log()).ready() == nil)
        #expect(Self.tap(Log(), dirty: true).ready() != nil)
    }

    @Test
    func `a publish adds, commits and pushes the cask`() throws {
        let log = Log()
        try Self.tap(log).publish("cask \"x\" do\n  version \"1.0\"\nend\n", as: "x")
        let commands = log.commands.withLock { $0 }
        #expect(commands.contains(["git", "add", "Casks/x.rb"]))
        #expect(commands.contains(["git", "commit", "-qm", "x 1.0"]))
        #expect(commands.last == ["git", "push", "-q"])
    }

    @Test
    func `a publish with nothing staged commits nothing`() throws {
        let log = Log()
        try Self.tap(log, staged: false).publish("cask \"x\" do\n  version \"1.0\"\nend\n", as: "x")
        #expect(!log.commands.withLock { $0 }.contains { $0.prefix(2) == ["git", "commit"] })
    }

    @Test
    func `a refused push is a failure that names the command and what it said`() {
        let tap = Homebrew.Tap(
            directory: "/tap",
            running: .init { input in
                guard Array(input.configuration.arguments.dropFirst()).prefix(2) == ["git", "push"] else {
                    return .init(status: .exited(code: 0))
                }
                return .init(status: .exited(code: 1), stderr: Array("rejected".utf8))
            },
            writing: .init(write: { _ in }, delete: { _ in }, copy: { _ in }, move: { _ in }),
            path: ["/usr/bin"]
        )
        #expect(throws: Homebrew.Tap.Failure("git push -q failed\nrejected")) {
            try tap.publish("cask \"x\" do\nend\n", as: "x")
        }
    }

    @Test
    func `a cask without a version is committed under its token alone`() throws {
        let log = Log()
        try Self.tap(log).publish("cask \"x\" do\nend\n", as: "x")
        #expect(log.commands.withLock { $0 }.contains(["git", "commit", "-qm", "x "]))
    }
}
