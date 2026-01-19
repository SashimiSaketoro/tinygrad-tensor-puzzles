// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MLXTensorPuzzles",
    platforms: [
        .macOS(.v14),
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "MLXTensorPuzzles",
            targets: ["MLXTensorPuzzles"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ml-explore/mlx-swift", from: "0.10.0")
    ],
    targets: [
        .target(
            name: "MLXTensorPuzzles",
            dependencies: [
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
                .product(name: "MLXRandom", package: "mlx-swift")
            ],
            path: "Sources/MLXTensorPuzzles"
        ),
        .testTarget(
            name: "MLXTensorPuzzlesTests",
            dependencies: ["MLXTensorPuzzles"],
            path: "Tests/MLXTensorPuzzlesTests"
        ),
    ]
)
