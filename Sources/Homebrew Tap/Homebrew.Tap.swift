public import Homebrew
public import File_System
public import File_System_Interface
import Kernel_File
public import Path
import Process
import Process_Interface

extension Homebrew {
    public struct Tap: Sendable {
        public let directory: Path::Path

        public let running: Process.Running

        public let writing: File.System.Writing

        public let path: [Path::Path]

        public init(directory: Path::Path, running: Process.Running, writing: File.System.Writing, path: [Path::Path]) {
            self.directory = directory
            self.running = running
            self.writing = writing
            self.path = path
        }
    }
}

extension Homebrew.Tap {
    public struct Failure: Swift.Error, Sendable, Equatable, CustomStringConvertible {
        public let description: Swift.String

        public init(_ description: Swift.String) {
            self.description = description
        }
    }
}

extension Homebrew.Tap {
    public func ready() -> Swift.String? {
        let status = run(["git", "status", "--porcelain"])
        return status.succeeded && status.output.isEmpty ? nil : "\(directory) is missing or dirty"
    }

    public func publish(_ cask: Swift.String, as token: Swift.String) throws(Failure) {
        let casks: Path::Path
        do throws(Path::Path.Error) {
            casks = try directory / Path::Path(validating: "Casks/\(token).rb")
        } catch {
            throw .init("\(token) names no cask: \(error)")
        }
        do {
            try? writing.delete(at: casks, contents: .deleted)
            try writing.write(Swift.Array(cask.utf8).map(Byte.init(bitPattern:)), to: casks, intermediates: .created, options: .init())
        } catch {
            throw .init("could not write \(casks): \(error)")
        }
        try execute(["git", "add", "Casks/\(token).rb"])
        if !run(["git", "diff", "--cached", "--quiet"]).succeeded {
            try execute(["git", "commit", "-qm", "\(token) \(version(of: cask))"])
        }
        try execute(["git", "push", "-q"])
    }
}

extension Homebrew.Tap {
    struct Output {
        let succeeded: Swift.Bool
        let output: Swift.String
        let error: Swift.String
    }

    func run(_ arguments: [Swift.String]) -> Output {
        let configuration = Process.Spawn.Configuration(
            executable: "/usr/bin/env",
            arguments: ["PATH=\(path.map(\.string).joined(separator: ":"))"] + arguments,
            stdout: .pipe,
            stderr: .pipe,
            directory: directory
        )
        do throws(Process.Error) {
            let output = try running(configuration)
            return .init(
                succeeded: output.status == .exited(code: 0),
                output: Swift.String(decoding: output.stdout ?? [], as: UTF8.self),
                error: Swift.String(decoding: output.stderr ?? [], as: UTF8.self)
            )
        } catch {
            return .init(succeeded: false, output: "", error: "\(arguments[0]): \(error)")
        }
    }

    func execute(_ arguments: [Swift.String]) throws(Failure) {
        let done = run(arguments)
        guard done.succeeded else {
            throw .init("\(arguments.joined(separator: " ")) failed\n\((done.error + done.output).split(separator: "\n").suffix(15).joined(separator: "\n"))")
        }
    }

    func version(of cask: Swift.String) -> Swift.String {
        cask.firstMatch(of: /(?m)^\s*version "([^"]*)"/).map { Swift.String($0.output.1) } ?? ""
    }
}
