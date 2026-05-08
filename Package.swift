// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "ShikimoriKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8)
    ],
    products: [
        .library(
            name: "ShikimoriKit",
            targets: ["ShikimoriKit"]
        )
    ],
    targets: [
        .target(
            name: "ShikimoriKit",
            dependencies: []
        ),
        .testTarget(
            name: "ShikimoriKitTests",
            dependencies: ["ShikimoriKit"]
        )
    ]
)
