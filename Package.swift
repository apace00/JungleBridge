// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "FlappyOlan",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "FlappyOlan",
            targets: ["FlappyOlan"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "FlappyOlan",
            dependencies: [],
            path: "Sources"
        )
    ]
)
