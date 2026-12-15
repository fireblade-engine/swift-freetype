// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Apple", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.2/CFreeType_Apple.artifactbundle.zip", checksum: "ae57ddbf07a0bff5648cd6a5a527013b6fec7f773701d9b070cec0cc7017f3a3"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Linux", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.2/CFreeType_Linux.artifactbundle.zip", checksum: "c9b140bb9f6f008a7bcb90dbaafba788ab95624297efd5938b18eff44f3bc32f"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Windows", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.2/CFreeType_Windows.artifactbundle.zip", checksum: "0343cb03b6c16da00c97aedbda9cc627ae63016118d7b7c19765a84a9c2dcc13"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// BEGIN PLATFORMS (written by the shared-actions manifest writer from its platforms.json; empty on main)
let platforms: [SupportedPlatform] = [.macOS("15.0"), .iOS("18.0"), .tvOS("26.0"), .visionOS("26.0")]
// END PLATFORMS

let package = Package(
    name: "swift-freetype",
    platforms: platforms.isEmpty ? nil : platforms, // SwiftPM rejects an empty list
    products: [.library(name: "FreeType", targets: ["FreeType"])],
    targets: binaries + [
        .target(name: "FreeType", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "FreeTypeTests", dependencies: ["FreeType"])
    ]
)
