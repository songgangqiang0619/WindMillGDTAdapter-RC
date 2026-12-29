// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillGDTAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "GDTAdapter", targets: ["GDTAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/GDT-Mobile-SDK/GDTMobSDK-Swift-Package.git", exact: "4.16.20")
    ],
    targets: [
        .binaryTarget(name: "WindMillGDTAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/0d2f64a0af34f9c135a81958c47cf4ae26eb926ff0d2126858f918b04c19521a/WindMillGDTAdapter.xcframework.zip", checksum: "0d2f64a0af34f9c135a81958c47cf4ae26eb926ff0d2126858f918b04c19521a"),
        .target(name: "GDTAdapterSupport", dependencies: [
            .target(name: "WindMillGDTAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "GDTMobSDK", package: "gdtmobsdk-swift-package")
        ])
    ]
)
