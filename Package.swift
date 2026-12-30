// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillGDTAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "GDTAdapter", targets: ["GDTAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/GDT-Mobile-SDK/GDTMobSDK-Swift-Package.git", exact: "4.16.20")
    ],
    targets: [
        .binaryTarget(name: "WindMillGDTAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/48519856b966320cca53a8a15998311e0c38d13cdeb158f63cd19d47d42e1394/WindMillGDTAdapter.xcframework.zip", checksum: "48519856b966320cca53a8a15998311e0c38d13cdeb158f63cd19d47d42e1394"),
        .target(name: "GDTAdapterSupport", dependencies: [
            .target(name: "WindMillGDTAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "GDTMobSDK", package: "gdtmobsdk-swift-package")
        ])
    ]
)
