// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Apple", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.0/CFreeType_Apple.artifactbundle.zip", checksum: "7799a0d148d53e6adcce6ee85d87a6e885f653eecbdee00f33ee8f6cca01f582"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Linux", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.0/CFreeType_Linux.artifactbundle.zip", checksum: "5db927bf289895cffdac6949cb1fd69d5998a7321472c289c37f8eeb1b10111a"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CFreeType_Windows", url: "https://github.com/fireblade-engine/swift-freetype/releases/download/2.15.0/CFreeType_Windows.artifactbundle.zip", checksum: "a4c5a7f26728747f8a1093975034310873ab9878b02c9e008144bfa7bc59c5c4"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

let package = Package(
    name: "swift-freetype",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v26), .visionOS(.v26)],
    products: [.library(name: "FreeType", targets: ["FreeType"])],
    targets: binaries + [
        .target(name: "FreeType", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "FreeTypeTests", dependencies: ["FreeType"])
    ]
)
