# Countly SDK for Kotlin Multiplatform: the Swift package

The [Countly SDK for Kotlin Multiplatform](https://github.com/angelix/countly-sdk-kmp) for apps written in Swift, on iOS 18.0
and later. In Xcode choose File > Add Package Dependencies and enter this repository's address, or add it to a package
manifest:

```swift
.package(url: "https://github.com/angelix/countly-sdk-kmp-swift", from: "0.3.1")
```

The product `CountlySDKLibrary` is the SDK, which the app's code imports as `Countly`. The product
`CountlyNotificationService` is for an app's notification service extension. The guide is
[The Swift API](https://github.com/angelix/countly-sdk-kmp/blob/v0.3.1/docs/swift-api.md).

The SDK is unofficial: Countly does not make or support it.

Kotlin's Swift export generated the package from the commit
[`c6a92ce419ded6665d26eb47ba59373ab189cd2a`](https://github.com/angelix/countly-sdk-kmp/commit/c6a92ce419ded6665d26eb47ba59373ab189cd2a) of the SDK's repository, and each release replaces the
files here: changes and issues belong [there](https://github.com/angelix/countly-sdk-kmp).
