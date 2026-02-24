// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FeedTurnSDK",
    platforms: [
        .iOS(.v14),
    ],
    products: [
        .library(name: "FeedTurnSDK", targets: ["FeedTurnSDK"]),
    ],
    targets: [
        .target(
            name: "FeedTurnSDK",
            path: "Sources/FeedTurnSDK"
        ),
        .testTarget(
            name: "FeedTurnSDKTests",
            dependencies: ["FeedTurnSDK"],
            path: "Tests/FeedTurnSDKTests"
        ),
    ]
)
