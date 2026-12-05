// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CNDPSDK",
    platforms: [
        .iOS(.v14),
        .macOS(.v12)
    ],
    products: [
        // iOS Only (Device Only, Smaller Size)
        .library(
            name: "CTKCNDP",
            targets: ["CTKCNDP"]),
        // Universal (Device + Simulator + macOS)
        .library(
            name: "CTKCNDP_Universal",
            targets: ["CTKCNDP_Universal"])
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "CTKCNDP",
            url: "https://github.com/michaelleechoicetech/CNDPSDK-iOS/releases/download/v1.1.123/CTKCNDP.xcframework.zip",
            checksum: "4aee452bfc19ee1c7e68fbdf931b5a30f44a6f7f068fbc3e69e6b452c6300492"
        ),
        .binaryTarget(
            name: "CTKCNDP_Universal",
            url: "https://github.com/michaelleechoicetech/CNDPSDK-iOS/releases/download/v1.1.123/CTKCNDP_Universal.xcframework.zip",
            checksum: "0fadb82b22e351cd8b90a9145b11435f5ac47d2e98aca3f2815e2c16ad4c8dfd"
        )
    ]
)
