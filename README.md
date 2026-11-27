# AMAShareUltralight

Ultralight passenger-data sharing provider for TRNSDK, used by `share(passengers:completionHandler:)` and `stopSharing()`.

## Requirements

- iOS 15.0+
- Xcode 26.2+ with a Swift 6.2 toolchain
- Depends on [ultralight-native-sdk](https://github.com/vbmobile/ultralight-native-sdk) and [AMADocModel](https://github.com/vbmobile/AMADocModel), resolved automatically

![AMAShareUltralight dependencies](images/dependencies_1.png)

## Installation

Add the package to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/vbmobile/AMAShareUltralight", .upToNextMinor(from: "4.2.0"))
]
```

Then add the `AMAShareUltralight` product to your target:

```swift
.product(name: "AMAShareUltralight", package: "AMAShareUltralight")
```

In Xcode, use **File > Add Package Dependencies** with the repository URL above. Use the provider version that matches your TRNSDK release; the compatible versions are listed in the TRN documentation.
