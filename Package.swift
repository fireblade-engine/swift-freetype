// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Apple", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.1/CFreeType_Apple.artifactbundle.zip", checksum: "91e6472ed8d698ff8202594801cb754541e56f4c213233b12d5cf3646c0ae7f1"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Linux", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.1/CFreeType_Linux.artifactbundle.zip", checksum: "c8e87c60fafc013d74528e3175e917c87450788cfc75110aad493aff8c359882"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Windows", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.1/CFreeType_Windows.artifactbundle.zip", checksum: "92d90bf4f3529b96df1dd648fc1912510d1f6359798c9fa8e170ef9ded1ffb06"),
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
    platforms: platforms,
    products: [.library(name: "FreeType", targets: ["FreeType"])],
    targets: binaries + [
        .target(name: "FreeType", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "FreeTypeTests", dependencies: ["FreeType"])
    ]
)
