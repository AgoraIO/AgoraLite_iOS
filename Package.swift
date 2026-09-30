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
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.0/AgoraRtcKit.xcframework.zip",
            checksum: "ac83cd6fc204d2c7adf3b54af32b5d7f26f39ee2070446e049e2c4907ab7aba0"
        ),
        .binaryTarget(
            name: "Agoraffmpeg",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.0/Agoraffmpeg.xcframework.zip",
            checksum: "28ff42ef9cada3d4482622f4dba33f6d69a41abe84f1eecdd5c4d601e0c683aa"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.0/AgoraSoundTouch.xcframework.zip",
            checksum: "aa2b7e17fb0919eb7de78e7578ac660458477c615a12c498085b53dac931e83f"
        ),
        .binaryTarget(
            name: "video_dec",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.0/video_dec.xcframework.zip",
            checksum: "6c3a7d25ceb8dd8aaa2dd1877e50255c49d655e6c34a052490e378d853e30ccd"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
