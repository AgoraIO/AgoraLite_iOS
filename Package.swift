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
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.12/AgoraRtcKit.xcframework.zip",
            checksum: "6042363f1924d320dd4d5621d2742bee06a29e67e619dab1079384a43ea7ebae"
        ),
        .binaryTarget(
            name: "Agoraffmpeg",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.12/Agoraffmpeg.xcframework.zip",
            checksum: "81b409d0f879bf8d80c0e21a04fa7c5217912d2686a384705ab514c98cd8ecca"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.12/AgoraSoundTouch.xcframework.zip",
            checksum: "b01fd2e4f70248a77c44531731d8c53077ec6f406b0a026c75c962cfcb57aff5"
        ),
        .binaryTarget(
            name: "video_dec",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.5.3-lite.12/video_dec.xcframework.zip",
            checksum: "589bef6ab54552e42420bdcee50c70bfb275f91deffd2a6588e0377d41daeeae"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
