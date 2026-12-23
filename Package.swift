// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "incits-4-1986",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "INCITS 4 1986",
            targets: ["INCITS 4 1986"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/incits-4", branch: "main")
    ],
    targets: [
        .target(
            name: "INCITS 4 1986",
            dependencies: [
                .product(name: "INCITS 4", package: "incits-4")
            ]
        ),
        .testTarget(
            name: "INCITS 4 1986 Tests",
            dependencies: [
                .target(name: "INCITS 4 1986")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
