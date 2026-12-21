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
        .library(name: "IEC 61966", targets: ["IEC 61966"]),
        .library(name: "IEC 61966 2-1", targets: ["IEC 61966 2-1"]),
        .library(name: "IEC 61966 Pixel", targets: ["IEC 61966 Pixel"]),
    ],
    traits: [
        .trait(name: "Pixel", description: "IEC 61966 Pixel: swift-pixel's encoded pixel from and to linear light through sRGB levels")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iec", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9899", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/pixel", branch: "main"),
    ],
    targets: [

        .target(
            name: "IEC 61966 2-1",
            dependencies: [
                .product(name: "IEC", package: "iec"),
                .target(name: "IEC 61966"),
                .product(name: "ISO 9899", package: "iso-9899"),
                .product(name: "ASCII", package: "ascii"),
            ]
        ),

        .target(
            name: "IEC 61966",
            dependencies: [
                .product(name: "IEC", package: "iec")
            ]
        ),

        .target(
            name: "IEC 61966 Pixel",
            dependencies: [
                .product(name: "IEC", package: "iec", condition: .when(traits: ["Pixel"])),
                .target(name: "IEC 61966"),
                .target(name: "IEC 61966 2-1"),
                .product(name: "Pixel", package: "pixel", condition: .when(traits: ["Pixel"])),
            ]
        ),

        .testTarget(
            name: "IEC 61966 Tests",
            dependencies: [
                .product(name: "IEC", package: "iec"),
                .target(name: "IEC 61966"),
                .target(name: "IEC 61966 2-1"),
            ]
        ),

        .testTarget(
            name: "IEC 61966 Pixel Tests",
            dependencies: [
                .product(name: "IEC", package: "iec", condition: .when(traits: ["Pixel"])),
                .target(name: "IEC 61966"),
                .target(name: "IEC 61966 2-1"),
                .target(name: "IEC 61966 Pixel"),
                .product(name: "Pixel", package: "pixel", condition: .when(traits: ["Pixel"])),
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
