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
            url: "https://github.com/michaelleechoicetech/CNDPSDK-iOS/releases/download/v1.1.121/CTKCNDP.xcframework.zip",
            checksum: "efc8d9c9e42199c9040cdbd29f6ed9e22e0d866088eb10fbe8d50f8533d07abf"
        ),
        .binaryTarget(
            name: "CTKCNDP_Universal",
            url: "https://github.com/michaelleechoicetech/CNDPSDK-iOS/releases/download/v1.1.121/CTKCNDP_Universal.xcframework.zip",
            checksum: "fe5c24b9c2be2b0701d21c78df65dc051ae1bc763c81a4fd05c2e92d8a05e2ab"
        )
    ]
)
