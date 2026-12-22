// swift-tools-version: 6.2
import PackageDescription

/// What the maintainers of the library need to bring in the design system and to keep to its manual.
let package = Package(
    name: "Tools",
    platforms: [.macOS(.v15)],
    products: [
        .executable(name: "import-design-system", targets: ["ImportDesignSystem"])
    ],
    dependencies: [
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", from: "0.65.1"),
        .package(url: "https://github.com/swiftlang/swift-syntax", from: "604.0.0"),
    ],
    targets: [
        .target(name: "DesignSystem"),
        .executableTarget(name: "ImportDesignSystem", dependencies: ["DesignSystem"]),
        .target(
            name: "PublicInterface",
            dependencies: [
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),
        .testTarget(name: "DesignSystemTests", dependencies: ["DesignSystem"]),
        .testTarget(name: "PublicInterfaceTests", dependencies: ["PublicInterface"]),
    ]
)
