// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "LinkyHub",
    platforms: [.iOS(.v13), .macOS(.v10_15), .tvOS(.v13), .watchOS(.v6)],
    products: [
        .library(name: "LinkyHub", targets: ["LinkyHub"]),
    ],
    targets: [
        .target(name: "LinkyHub", path: "Sources/LinkyHub"),
        .testTarget(name: "LinkyHubTests", dependencies: ["LinkyHub"]),
    ],
    swiftLanguageModes: [.v6]
)
