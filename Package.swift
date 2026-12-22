// swift-tools-version: 6.2
import PackageDescription

/// The inclusive components, layouts and design tokens of the association Digitale Barrierefreiheit for iOS
/// apps.
let package = Package(
    name: "incl-ios",
    defaultLocalization: "de",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "DbfUI", targets: ["DbfUI"]),
        .library(name: "DbfDesign", targets: ["DbfDesign"]),
    ],
    targets: [
        .target(name: "DbfDesign", resources: [.process("Resources")]),
        .target(name: "DbfUI", dependencies: ["DbfDesign"], resources: [.process("Resources")]),
        .target(name: "DbfTestSupport", dependencies: ["DbfDesign"], path: "Tests/DbfTestSupport"),
        .testTarget(name: "DbfDesignTests", dependencies: ["DbfDesign", "DbfTestSupport"]),
        .testTarget(name: "DbfUITests", dependencies: ["DbfUI", "DbfTestSupport"]),
    ]
)
