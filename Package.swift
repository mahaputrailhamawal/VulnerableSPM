// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "VulnerableSPM",
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", exact: "5.7.0"),
        .package(url: "https://github.com/onevcat/Kingfisher.git", exact: "7.8.0")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "VulnerableSPM"
        ),
        .testTarget(
            name: "VulnerableSPMTests",
            dependencies: ["Alamofire", "Kingfisher"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
