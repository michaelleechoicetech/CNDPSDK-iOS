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
            url: "https://github.com/michaelleechoicetech/CNDPSDK-iOS/releases/download/v1.1.125/CTKCNDP.xcframework.zip",
            checksum: "7f1c67d7157f67cd866f885b5de87e5bfbc2cc24c01f8b467c63a7b3b9c0ec87"
        ),
        .binaryTarget(
            name: "CTKCNDP_Universal",
            url: "https://github.com/michaelleechoicetech/CNDPSDK-iOS/releases/download/v1.1.125/CTKCNDP_Universal.xcframework.zip",
            checksum: "c4a394b477a1226d731d8fcc7ec84df0b045a5f8b9bf97726f76d9cd13527c6e"
        )
    ]
)
