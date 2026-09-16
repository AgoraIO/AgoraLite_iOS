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
        .package(url: "https://github.com/AgoraIO/AgoraInfra_iOS.git", .exact("1.3.16"))
    ],
    targets: [
        .binaryTarget(
            name: "AgoraRtcKit",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.4/AgoraRtcKit.xcframework.zip",
            checksum: "1d3c8b2ee344cb5c4fa51b6827a796738899f98a4feaf687e1678cb5e3f32680"
        ),
        .binaryTarget(
            name: "Agoraffmpeg",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.4/Agoraffmpeg.xcframework.zip",
            checksum: "2feffd80372e1548bbda58852642e24d6a1a158b445a7266231f59a0f98346d1"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.4/AgoraSoundTouch.xcframework.zip",
            checksum: "3f8ff41b60bd93cfc6bec59ca16bbc64eebf89c4d7b2f3ab7f5b09edeaba96ce"
        ),
        .binaryTarget(
            name: "video_dec",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.4/video_dec.xcframework.zip",
            checksum: "05347c877d0b390a2b081c2f407298640b8cc66c00a428bad8e7645b25b797d5"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
