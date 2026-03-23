// swift-tools-version: 6.2
// version: 1.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BaseObject",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "BaseObject",
            targets: ["BaseObject"]
        ),
    ],
    targets: [
        .target(
            name: "BaseObject"
        )
    ],
    swiftLanguageModes: [.v5]
)
