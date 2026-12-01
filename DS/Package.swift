// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "DS",
    defaultLocalization: "pt-BR",
    products: [
        .library(
            name: "DS",
            targets: ["DS"]
        ),
    ],
    targets: [
        .target(
            name: "DS",
            resources: [
                .process("Resources")      // Resources/<Componente>/<idioma>.lproj/*.strings
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "DSTests",
            dependencies: ["DS"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
