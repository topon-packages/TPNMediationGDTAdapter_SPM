// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationGDTAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationGDTAdapter",
            targets: ["TPNMediationGDTAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/GDT-Mobile-SDK/GDTMobSDK-Swift-Package.git", exact: "4.16.20")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkGDTAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkGDTAdapter/41620.2.0/AnyThinkGDTAdapter-41620.2.0.zip",
            checksum: "d1e3454dcb645a9bfe82d8205064f8c36f58b7ea9e2f315a3ac98cc858eb4b53"
        ),
        .target(
            name: "TPNMediationGDTAdapterTarget",
            dependencies: [
                "AnyThinkGDTAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "GDTMobSDK", package: "GDTMobSDK-Swift-Package")
            ],
            path: "Sources/TPNMediationGDTAdapterTarget"
        )
    ]
)
