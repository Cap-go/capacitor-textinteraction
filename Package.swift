// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorTextinteraction",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorTextinteraction",
            targets: ["TextInteractionPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "TextInteractionPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/TextInteractionPlugin"),
        .testTarget(
            name: "TextInteractionPluginTests",
            dependencies: ["TextInteractionPlugin"],
            path: "ios/Tests/TextInteractionPluginTests")
    ]
)
