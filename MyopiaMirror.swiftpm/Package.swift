// swift-tools-version: 6.0

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "MyopiaMirror",
    platforms: [
        .iOS("17.0")
    ],
    products: [
        .iOSApplication(
            name: "MyopiaMirror",
            targets: ["AppModule"],
            bundleIdentifier: "com.davkilerthej.myopiamirror",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .heart),
            accentColor: .presetColor(.teal),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "Sources"
        )
    ]
)
