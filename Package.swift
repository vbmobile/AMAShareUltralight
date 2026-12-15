// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "AMAShareUltralight",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "AMAShareUltralight",
            targets: ["AMAShareUltralight"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/vbmobile/AMADocModel",
                 .upToNextMinor(from: "4.4.0")),
        .package(url: "https://github.com/vbmobile/ultralight-native-sdk",
                 exact: "4.2.1")
    ],
    targets: [
        .binaryTarget(
            name: "AMAShareUltralightBinary",
            url: "https://vbmobileidstorage.blob.core.windows.net/1a-ios/AMAShareUltralight/AMAShareUltralight-4.3.0.zip",
            checksum: "05f105a04e23294d27cad8234563a0a0f61ba72b43437a27f42b9ebc3c4b47a2"
        ),
        .target(
            name: "AMAShareUltralight",
            dependencies: [
                "AMAShareUltralightBinary",
                .product(name: "AMADocModel", package: "AMADocModel"),
                .product(name: "UltralightFramework", package: "ultralight-native-sdk")
            ],
            path: "Sources/AMAShareUltralight"
        )
    ]
)
