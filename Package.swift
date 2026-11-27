// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SR66UIViewAutoCornerExtension",
    
    platforms: [
        .iOS(.v13)
    ],
    
    products: [
        .library(
            name: "SR66UIViewAutoCornerExtension",
            targets: ["SR66UIViewAutoCornerExtension"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewUtilities",
            from: "1.0.0"
        ),
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis",
            from: "1.0.0"
        )
    ],
    targets: [
        .target(
            name: "SR66UIViewAutoCornerExtension",
            dependencies: [
                .product(
                    name: "SR66UIViewUtilities",
                    package: "SR66UIViewUtilities"
                ),
                .product(
                    name: "SR66UIViewLengthCalculationBasis",
                    package: "SR66UIViewLengthCalculationBasis"
                )
            ]
        )
    ]
)
