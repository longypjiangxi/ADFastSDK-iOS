// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ADFastSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "ADFastSDK", targets: ["ADFastSDK"])
    ],
    targets: [
        .binaryTarget(name: "ADFastSDK", path: "ADFastSDK.xcframework")
    ]
)
