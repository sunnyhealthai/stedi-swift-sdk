// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "StediHealthcareEligibility",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: [
        .library(
            name: "StediHealthcareEligibility",
            targets: ["StediHealthcareEligibility"]
        ),
    ],
    targets: [
        .target(
            name: "StediHealthcareEligibility",
            path: "Sources/StediHealthcareEligibility"
        ),
    ]
)
