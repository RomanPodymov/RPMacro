// swift-tools-version: 5.9
import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "RPMacro",
    platforms: [
        .macOS(.v13), .iOS(.v17)
    ],
    products: [
        .library(name: "RPMacro", targets: ["RPMacro"]),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax", "509.0.0"..<"603.0.0")
    ],
    targets: [
        .macro(
            name: "RPMacroImplementation",
            dependencies: [
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax")
            ]
        ),
        .target(
            name: "RPMacro",
            dependencies: [
                "RPMacroImplementation"
            ]
        )
    ]
)
