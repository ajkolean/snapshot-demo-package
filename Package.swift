// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SnapshotDemo",
    platforms: [
        .macOS(.v14),
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "SnapshotDemo",
            targets: ["SnapshotDemo"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/ajkolean/swift-snapshot-testing.git", branch: "feature/swift-testing-attachments")
    ],
    targets: [
        .target(
            name: "SnapshotDemo"
        ),
        .testTarget(
            name: "SnapshotDemoTests",
            dependencies: [
                "SnapshotDemo",
                .product(name: "SnapshotTesting", package: "swift-snapshot-testing")
            ]
        ),
    ]
)
