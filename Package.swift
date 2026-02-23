// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FeedSenseSDK",
    platforms: [
        .iOS(.v14),
    ],
    products: [
        .library(name: "FeedSenseSDK", targets: ["FeedSenseSDK"]),
    ],
    targets: [
        .target(
            name: "FeedSenseSDK",
            path: "Sources/FeedSenseSDK"
        ),
        .testTarget(
            name: "FeedSenseSDKTests",
            dependencies: ["FeedSenseSDK"],
            path: "Tests/FeedSenseSDKTests"
        ),
    ]
)
