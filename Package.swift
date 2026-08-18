// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SwiftUIRatingPopups",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "SwiftUIRatingPopups",
            targets: ["SwiftUIRatingPopups"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "SwiftUIRatingPopups",
            dependencies: []
        ),
        .testTarget(
            name: "SwiftUIRatingPopupsTests",
            dependencies: ["SwiftUIRatingPopups"]
        ),
    ]
)
