// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "MetricSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "MetricSDKSPM",
            type: .dynamic,
            targets: ["MetricSDKWrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/iProov/ios.git", exact: "11.0.3"),
        .package(url: "https://gitlab.com/oz-forensics/oz-mobile-ios-sdk.git", exact: "8.7.0")
    ],
    targets: [
        .binaryTarget(
            name: "MetricSDK",
            url: "https://github.com/Metric-Africa/metric-sdk-ios/releases/download/v1.3.1/MetricSDK.zip",
            checksum: "47b5d31cac105d289f8bc9574a8d3685a7f6c749a9d4c9dd720c5bd4dc22b707"
        ),
        .binaryTarget(
            name: "IDLiveFaceCamera",
            url: "https://github.com/Metric-Africa/metric-sdk-ios/releases/download/v1.3.1/IDLiveFaceCamera.zip",
            checksum: "5c29f082c6546098029f0e1cf591bf8c64c9d5f9cf557bd4fb180836ff08c72a"
        ),
        .binaryTarget(
            name: "IDLiveFaceDetection",
            url: "https://github.com/Metric-Africa/metric-sdk-ios/releases/download/v1.3.1/IDLiveFaceDetection.zip",
            checksum: "8927cc37bcc17d0d4a3c813dde02a0ae37daeb03738c7c6b623065d28c878777"
        ),
        .binaryTarget(
            name: "IDLiveFaceIAD",
            url: "https://github.com/Metric-Africa/metric-sdk-ios/releases/download/v1.3.1/IDLiveFaceIAD.zip",
            checksum: "9e78e2ece330c23cbfd7385090b258f9795827d5c61b0eebb70e3c6870de13cf"
        ),
        .target(
            name: "MetricSDKWrapper",
            dependencies: [
                .target(name: "MetricSDK"),
                .target(name: "IDLiveFaceCamera"),
                .target(name: "IDLiveFaceDetection"),
                .target(name: "IDLiveFaceIAD"),
                .product(name: "iProov", package: "ios"),
                .product(name: "OZLivenessSDK", package: "oz-mobile-ios-sdk"),
                .product(name: "OZLivenessSDKOnDeviceResources", package: "oz-mobile-ios-sdk")
            ],
            path: "Sources/MetricSDKWrapper"
        )
    ]
)
