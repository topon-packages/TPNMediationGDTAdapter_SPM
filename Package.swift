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
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkGDTAdapter/4.16.20.2.0/AnyThinkGDTAdapter-4.16.20.2.0.zip",
            checksum: "TODO_CHECKSUM"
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
