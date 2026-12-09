// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "Greenhouse", targets: [
    .target(name: "Greenhouse"),
    .testTarget(name: "GreenhouseTests", dependencies: ["Greenhouse"])
])
