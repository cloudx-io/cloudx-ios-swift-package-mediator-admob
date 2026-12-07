// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXAdMobMediator",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXAdMobMediator",
            targets: ["CloudXAdMobMediatorPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.14.0"
        ),
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
            exact: "13.13.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXAdMobMediator",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-admob/releases/download/binary/13130000.0.0/CloudXAdMobMediator.xcframework.zip",
            checksum: "9e1318531c49190a21c2488b7d383f498fcb4718480253c2e5faa3db1825b560"
        ),
        .target(
            name: "CloudXAdMobMediatorPackage",
            dependencies: [
                "CloudXAdMobMediator",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
            ]
        ),
        .testTarget(
            name: "CloudXAdMobMediatorSwiftTests",
            dependencies: ["CloudXAdMobMediatorPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXAdMobMediatorObjCTests",
            dependencies: ["CloudXAdMobMediatorPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
