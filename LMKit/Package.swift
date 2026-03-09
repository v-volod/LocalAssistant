// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "LMKit",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
    ],
    products: [
        .library(
            name: "LMKit",
            targets: ["LMKit"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/ml-explore/mlx-swift-lm/",
            .upToNextMajor(from: "2.30.3")
        ),
    ],
    targets: [
        .target(
            name: "LMKit",
            dependencies: [
                .product(name: "MLXLLM", package: "mlx-swift-lm")
            ]
        ),
    ]
)
