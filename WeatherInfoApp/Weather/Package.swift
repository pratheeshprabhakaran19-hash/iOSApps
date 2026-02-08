// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Weather",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Weather",
            targets: ["Weather"]
        ),
    ],
    dependencies: [
        .package(path: "../Utilities")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Weather",
            dependencies: [
                .product(name: "Utilities", package: "Utilities")
            ]
        ),
        .testTarget(
            name: "WeatherTests",
            dependencies: ["Weather"]
        ),
    ]
)

