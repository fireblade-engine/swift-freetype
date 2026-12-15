# swift-freetype

[![license](https://img.shields.io/badge/license-MIT-brightgreen.svg)](LICENSE)
[![release](https://img.shields.io/github/v/release/fireblade-engine/swift-freetype)](https://github.com/fireblade-engine/swift-freetype/releases/latest)
[![build](https://github.com/fireblade-engine/swift-freetype/actions/workflows/dependency.yml/badge.svg?branch=main)](https://github.com/fireblade-engine/swift-freetype/actions/workflows/dependency.yml)

[FreeType](https://github.com/freetype/freetype), a font rendering library in C, as a Swift package with prebuilt static libraries. Developed and maintained as part of the [Fireblade Game Engine project](https://github.com/fireblade-engine).

---

## Installation

swift-freetype requires Swift 6.2 or later and Swift Package Manager (SPM). It supports macOS, iOS, tvOS, and visionOS (arm64), Linux (x86_64), and Windows (x86_64).

Add it to your `Package.swift`:

```swift
// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyGame",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-freetype.git", from: "2.15.0")
    ],
    targets: [
        .executableTarget(
            name: "MyGame",
            dependencies: [.product(name: "FreeType", package: "swift-freetype")])
    ]
)
```

> [!IMPORTANT]
> Depend on a release, not on `main`: the prebuilt libraries are attached to releases only.

---

## Quickstart

The `FreeType` module exposes the C API of FreeType unchanged (the main header `freetype.h` and `ftoutline.h`):

```swift
import FreeType

func freeTypeWorks() -> Bool {
    var library: FT_Library?
    guard FT_Init_FreeType(&library) == 0, let library else {
        return false
    }
    FT_Done_FreeType(library)
    return true
}
```

The full API is documented in the [FreeType documentation](https://freetype.org/freetype2/docs/reference/).

---

## Versioning

Versions follow upstream: MAJOR.MINOR is the FreeType version, and PATCH is the upstream patch × 100 plus the revision of this package. Each release names the exact upstream tag.

---

## Contributing

This project is maintained by [Christian Treffs](https://github.com/ctreffs). Report problems with the library itself [upstream](https://github.com/freetype/freetype/issues), and problems with this package [here](https://github.com/fireblade-engine/swift-freetype/issues).

How to build, test, update, and release it: [dependency repo guide](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

---

## License

The code in this repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

The packaged library keeps its own license, which your product must also follow: FreeType, which you may use under your choice of the FreeType License (FTL) or the GNU General Public License version 2. The overview of that choice is [LICENSES/FreeType.txt](LICENSES/FreeType.txt); only the FTL text is included, as [LICENSES/FreeType-FTL.txt](LICENSES/FreeType-FTL.txt), the GPLv2 text is not.
