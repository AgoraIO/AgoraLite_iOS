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
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.1/AgoraRtcKit.xcframework.zip",
            checksum: "5c443197d49a98dabc8e40f37975901433e744787ab01c890422dece8596fa25"
        ),
        .binaryTarget(
            name: "Agoraffmpeg",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.1/Agoraffmpeg.xcframework.zip",
            checksum: "a32984f1db47bf05a0d52b93734467c9f9f01173864f40f5d7e9c55a1b8db3b4"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.1/AgoraSoundTouch.xcframework.zip",
            checksum: "a9e429f8bdddf89bb54cf70c8308c07caa34b8f3d6248f904fe354d695b728a1"
        ),
        .binaryTarget(
            name: "video_dec",
            url: "https://download.agora.io/swiftpm/AgoraLite_iOS/4.7.1/video_dec.xcframework.zip",
            checksum: "435efebe53d0ad44784a279c2d594f88aea24e23c4451c4a39553b592c20773c"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
