// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ScreepsKit",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "ScreepsKit",
            targets: ["ScreepsKit"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/swiftwasm/JavaScriptKit.git",
            from: "0.20.0"
        ),
    ],
    targets: [
        .target(
            name: "ScreepsKit",
            dependencies: [
                .product(name: "JavaScriptKit", package: "JavaScriptKit"),
                .product(name: "JavaScriptEventLoop", package: "JavaScriptKit"),
            ]
        ),
        .testTarget(
            name: "ScreepsKitTests",
            dependencies: ["ScreepsKit"]
        ),
    ]
)
