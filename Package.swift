// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillKSAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "KSAdapter", targets: ["KSAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/songgangqiang0619/KSAdSDK.git", exact: "5.11.20")
    ],
    targets: [
        .binaryTarget(name: "WindMillKSAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/d63ae1b17d916c413c99b6c150f213f33eec6ad1307533c678194624df321ede/WindMillKSAdapter.xcframework.zip", checksum: "d63ae1b17d916c413c99b6c150f213f33eec6ad1307533c678194624df321ede"),
        .target(name: "KSAdapterSupport", dependencies: [
            .target(name: "WindMillKSAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "KSAdSDK", package: "ksadsdk")
        ])
    ]
)
