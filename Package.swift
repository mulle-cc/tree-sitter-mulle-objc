// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterMulleObjc",
    products: [
        .library(name: "TreeSitterMulleObjc", targets: ["TreeSitterMulleObjc"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ChimeHQ/SwiftTreeSitter", from: "0.8.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterMulleObjc",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterMulleObjcTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterMulleObjc",
            ],
            path: "bindings/swift/TreeSitterMulleObjcTests"
        )
    ],
    cLanguageStandard: .c11
)
