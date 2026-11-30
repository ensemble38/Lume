// swift-tools-version: 6.2
import PackageDescription

/// A dynamic library so AetherEngine and its AetherLib* frameworks link into an
/// image of their own, apart from KSPlayer's Libav* frameworks in Lume's.
/// Library evolution keeps the Aether C modules out of Lume's compile; SwiftPM
/// accepts the unsafe flag because Lume consumes this package by path.
let package = Package(
    name: "LumeAetherBridge",
    platforms: [
        .iOS(.v18),
        .tvOS(.v18),
        .macOS(.v15)
    ],
    products: [
        .library(name: "LumeAetherBridge", type: .dynamic, targets: ["LumeAetherBridge"])
    ],
    dependencies: [
        // v7.75.0 plus the Xcode 26.6 release-build type-check fix used by
        // this sideload build. Pin the revision so future builds are exact.
        .package(
            url: "https://github.com/ensemble38/AetherEngine",
            revision: "adc65e8eac190a72269d8f4efefab9b8e8a27b57"
        )
    ],
    targets: [
        .target(
            name: "LumeAetherBridge",
            dependencies: [
                .product(name: "AetherEngine", package: "AetherEngine")
            ],
            swiftSettings: [
                .unsafeFlags(["-enable-library-evolution"]),
                .defaultIsolation(MainActor.self)
            ]
        )
    ]
)
