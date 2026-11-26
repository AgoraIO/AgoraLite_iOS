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
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.9/AgoraRtcKit.xcframework.zip",
            checksum: "e73b9b48d7eee63fffd833e18027bcbfff55ffaeeac311d31c2e85ef02a8f9e1"
        ),
        .binaryTarget(
            name: "Agoraffmpeg",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.9/Agoraffmpeg.xcframework.zip",
            checksum: "f5645fc1389a4722d4f5acb0a35af28615372b04c37e4e665726ed0cf634e0c8"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.9/AgoraSoundTouch.xcframework.zip",
            checksum: "fe222f0c9d4f4e0828109f702b0c891ea1015ccfbfa6f42db795392d744bd4df"
        ),
        .binaryTarget(
            name: "video_dec",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.9/video_dec.xcframework.zip",
            checksum: "784bd47c566c976a0a79ac6828873aca78bf095c615fabcfdd1e1e4b7e223bf8"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
