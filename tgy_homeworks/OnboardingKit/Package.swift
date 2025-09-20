// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    
    name: "OnboardingKit",

    platforms: [
        .iOS(.v16)
    ],

    products: [
        .library(
            name: "OnboardingKit",
            targets: ["OnboardingKit"]),
    ],

    dependencies: [
        
    ],
    
    targets: [
        .target(
            name: "OnboardingKit",
            dependencies: [],
            path: "Sources/OnboardingKit"
         )
        
    ]
)
