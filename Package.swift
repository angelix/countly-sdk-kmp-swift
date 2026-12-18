// swift-tools-version: 5.9

import PackageDescription
let package = Package(
    name: "CountlySDK",
    platforms: [
        .iOS("18.0")
    ],
    products: [
        .library(name: "CountlyNotificationService", targets: ["CountlyNotificationService"]),
        .library(
            name: "CountlySDKLibrary",
            targets: ["ExportedKotlinPackages", "KotlinRuntimeSupport", "KotlinCoroutineSupport", "Countly", "CountlySDK", "OrgJetbrainsKotlinxKotlinxCoroutinesCore", "OrgJetbrainsKotlinxKotlinxSerializationJson", "OrgJetbrainsKotlinxKotlinxSerializationCore", "KotlinStdlib"]
        )
    ],
    targets: [
        .target(name: "CountlyNotificationService"),
        .binaryTarget(
            name: "CountlySDKKotlin",
            url: "https://github.com/angelix/countly-sdk-kmp/releases/download/v0.3.0/CountlySDKKotlin.xcframework.zip", checksum: "6422ffc93f6b9b5e8dbb1dc83ec90a8c1c10ec1c7674e9ebe250c4db7f94f94b"
        ),
        .target(
            name: "ExportedKotlinPackages",
            dependencies: ["KotlinRuntime"]
        ),
        .target(
            name: "KotlinRuntimeSupport",
            dependencies: ["KotlinRuntimeSupportBridge", "KotlinRuntime"]
        ),
        .target(
            name: "KotlinRuntimeSupportBridge"
        ),
        .target(
            name: "KotlinCoroutineSupport",
            dependencies: ["KotlinRuntimeSupport", "KotlinCoroutineSupportBridge", "KotlinRuntime"]
        ),
        .target(
            name: "KotlinCoroutineSupportBridge"
        ),
        .target(
            name: "Countly",
            dependencies: ["ExportedKotlinPackages", "KotlinCoroutineSupport", "KotlinRuntimeSupport", "KotlinStdlib", "OrgJetbrainsKotlinxKotlinxCoroutinesCore", "OrgJetbrainsKotlinxKotlinxSerializationJson", "SharedBridge_Countly", "KotlinRuntime"],
            resources: [.copy("PrivacyInfo.xcprivacy")]
        ),
        .target(
            name: "SharedBridge_Countly"
        ),
        .target(
            name: "CountlySDK",
            dependencies: ["KotlinCoroutineSupport", "KotlinRuntimeSupport", "SharedBridge_CountlySDK", "KotlinRuntime"]
        ),
        .target(
            name: "SharedBridge_CountlySDK"
        ),
        .target(
            name: "OrgJetbrainsKotlinxKotlinxCoroutinesCore",
            dependencies: ["ExportedKotlinPackages", "KotlinCoroutineSupport", "KotlinRuntimeSupport", "SharedBridge_OrgJetbrainsKotlinxKotlinxCoroutinesCore", "KotlinRuntime"]
        ),
        .target(
            name: "SharedBridge_OrgJetbrainsKotlinxKotlinxCoroutinesCore"
        ),
        .target(
            name: "OrgJetbrainsKotlinxKotlinxSerializationJson",
            dependencies: ["ExportedKotlinPackages", "KotlinCoroutineSupport", "KotlinRuntimeSupport", "KotlinStdlib", "OrgJetbrainsKotlinxKotlinxSerializationCore", "SharedBridge_OrgJetbrainsKotlinxKotlinxSerializationJson", "KotlinRuntime"]
        ),
        .target(
            name: "SharedBridge_OrgJetbrainsKotlinxKotlinxSerializationJson"
        ),
        .target(
            name: "OrgJetbrainsKotlinxKotlinxSerializationCore",
            dependencies: ["ExportedKotlinPackages", "KotlinCoroutineSupport", "KotlinRuntimeSupport", "KotlinStdlib", "SharedBridge_OrgJetbrainsKotlinxKotlinxSerializationCore", "KotlinRuntime"]
        ),
        .target(
            name: "SharedBridge_OrgJetbrainsKotlinxKotlinxSerializationCore"
        ),
        .target(
            name: "KotlinStdlib",
            dependencies: ["ExportedKotlinPackages", "KotlinCoroutineSupport", "KotlinRuntimeSupport", "KotlinBridges_KotlinStdlib", "KotlinRuntime"]
        ),
        .target(
            name: "KotlinBridges_KotlinStdlib"
        ),
        .target(
            name: "KotlinRuntime",
            dependencies: ["CountlySDKKotlin"]
        )
    ]
)
