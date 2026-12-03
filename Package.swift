// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RollershopCapacitorEmarsysSdk",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "RollershopCapacitorEmarsysSdk",
            targets: ["EmarsysPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/emartech/ios-emarsys-sdk.git", from: "3.10.2")
    ],
    targets: [
        .target(
            name: "EmarsysPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "EmarsysSDKLibrary", package: "ios-emarsys-sdk"),
            ],
            path: "ios/Sources/EmarsysPlugin"),
        .testTarget(
            name: "EmarsysPluginTests",
            dependencies: ["EmarsysPlugin"],
            path: "ios/Tests/EmarsysPluginTests")
    ]
)