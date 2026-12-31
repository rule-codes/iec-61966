// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iec-61966",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IEC 61966", targets: ["IEC 61966"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iec-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "IEC 61966",
            dependencies: [
                .product(name: "IEC", package: "iec-publications")
            ]
        ),
        .testTarget(
            name: "IEC 61966 Tests",
            dependencies: [
                .product(name: "IEC", package: "iec-publications"),
                .target(name: "IEC 61966"),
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
