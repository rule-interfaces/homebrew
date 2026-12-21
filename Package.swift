// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "homebrew",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Homebrew", targets: ["Homebrew"]),
        .library(name: "Homebrew Tap", targets: ["Homebrew Tap"]),
        .library(name: "Homebrew Release", targets: ["Homebrew Release"]),
    ],
    traits: [
        .trait(name: "Release", description: "Homebrew Release: the answer to the cask contract of an app's release in rule-codes/release")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/nist-fips-180-4", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/path", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main", traits: ["Interface"]),
        .package(url: "https://github.com/rule-codes/kernel", branch: "main"),
        .package(url: "https://github.com/rule-codes/version", branch: "main", traits: ["Parser"]),
        .package(url: "https://github.com/rule-codes/release", branch: "main", traits: ["App"]),
    ],
    targets: [
        .target(
            name: "Homebrew",
            dependencies: [
                .product(name: "NIST FIPS 180-4 Digest", package: "nist-fips-180-4"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Version", package: "version"),
            ]
        ),
        .target(
            name: "Homebrew Tap",
            dependencies: [
                .target(name: "Homebrew"),
                .product(name: "File System", package: "file-system"),
                .product(name: "File System Interface", package: "file-system"),
                .product(name: "Kernel File", package: "kernel"),
                .product(name: "Path", package: "path"),
                .product(name: "Process", package: "process"),
                .product(name: "Process Interface", package: "process"),
            ]
        ),
        .target(
            name: "Homebrew Release",
            dependencies: [
                .target(name: "Homebrew"),
                .target(name: "Homebrew Tap"),
                .product(name: "Version", package: "version", condition: .when(traits: ["Release"])),
                .product(name: "Release App", package: "release", condition: .when(traits: ["Release"])),
            ]
        ),
        .testTarget(
            name: "Homebrew Tests",
            dependencies: [
                .target(name: "Homebrew"),
                .product(name: "NIST FIPS 180-4 Digest", package: "nist-fips-180-4"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Version", package: "version"),
            ]
        ),
        .testTarget(
            name: "Homebrew Release Tests",
            dependencies: [
                .target(name: "Homebrew"),
                .target(name: "Homebrew Tap"),
                .target(name: "Homebrew Release"),
                .product(name: "File System", package: "file-system"),
                .product(name: "File System Interface", package: "file-system"),
                .product(name: "Path", package: "path"),
                .product(name: "Process", package: "process"),
                .product(name: "Process Interface", package: "process"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
