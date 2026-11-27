// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AgoraLite_iOS",
    defaultLocalization: "en",
    platforms: [.iOS(.v9)],
    products: [
        .library(name: "RtcBasic", targets: ["AgoraRtcKit", "Agoraffmpeg", "AgoraSoundTouch", "video_dec", "AgoraInfra_iOS"]),
    ],
    dependencies: [
        .package(url: "https://github.com/AgoraIO/AgoraInfra_iOS.git", .exact("1.3.5"))
    ],
    targets: [
        .binaryTarget(
            name: "AgoraRtcKit",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.6.4-lite.2/AgoraRtcKit.xcframework.zip",
            checksum: "cfc9c25f486fe616c8b61da53fd179331539f2230f9698f2e61b210e715c9408"
        ),
        .binaryTarget(
            name: "Agoraffmpeg",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.6.4-lite.2/Agoraffmpeg.xcframework.zip",
            checksum: "68732d5ca45644ebfac3f822336bba29e5c39ae759c6280f139c83d4c182f89e"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.6.4-lite.2/AgoraSoundTouch.xcframework.zip",
            checksum: "573d510a32d41e666b52e7ba60eb2a3f181fbbea869cf53099302b09f20ebbe7"
        ),
        .binaryTarget(
            name: "video_dec",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.6.4-lite.2/video_dec.xcframework.zip",
            checksum: "b4198ad6f63e07d8a1b3ec48c26c07915300128e872762cf3e6375f07046425f"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
