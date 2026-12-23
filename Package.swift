// swift-tools-version:5.9
import PackageDescription

let package = Package(
        name: "NLESPProvision",
        platforms: [
                .iOS(.v13)
        ],
        products: [
                .library(name: "NLESPProvision", targets: ["NLESPProvision"])
        ],
        dependencies: [
                .package(url: "https://github.com/apple/swift-protobuf.git", from: "1.22.0"),
                .package(url: "https://github.com/NealWills/MMTToolForXCGLog.git", from: "0.1.8")
        ],
        targets: [
                .target(
                        name: "NLESPProvision",
                        dependencies: [
                                .product(name: "SwiftProtobuf", package: "swift-protobuf"),
                                "MMTToolForXCGLog"
                        ],
                        path: "NLESPProvision/Classes"
                )
        ]
)
