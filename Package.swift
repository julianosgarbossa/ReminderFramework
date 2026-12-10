// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "ReminderFramework",
    platforms: [
        .iOS("26.5")
    ],
    products: [
        .library(
            name: "ReminderFramework",
            targets: ["ReminderFramework"]
        )
    ],
    targets: [
        .target(
            name: "ReminderFramework",
            path: "ReminderFramework",
            resources: [
                .process("Resources")
            ]
        )
    ]
)
