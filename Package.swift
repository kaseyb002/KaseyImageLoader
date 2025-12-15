// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "KaseyImageLoader",
    platforms: [
        .iOS(.v17),
        .macOS(.v10_15),
        .tvOS(.v13),
        .watchOS(.v6),
    ],
    products: [
        .library(
            name: "KaseyImageLoader",
            targets: ["KaseyImageLoader"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/kaseyb002/KaseyExtensions", branch: "main"),
        .package(url: "https://github.com/kean/Nuke", branch: "main"),
    ],
    targets: [
        .target(
            name: "KaseyImageLoader",
            dependencies: [
                .product(name: "KaseyExtensions", package: "KaseyExtensions"),
                .product(name: "Nuke", package: "Nuke"),
                .product(name: "NukeUI", package: "Nuke"),
            ],
        ),
        .testTarget(
            name: "KaseyImageLoaderTests",
            dependencies: ["KaseyImageLoader"]
        ),
    ]
)
