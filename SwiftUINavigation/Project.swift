import ProjectDescription

let project = Project(
    name: "SwiftUINavigation",
    options: .options(
        defaultKnownRegions: ["en", "hu"],
        developmentRegion: "en"
    ),
    targets: [
        .target(
            name: "SwiftUINavigation",
            destinations: .iOS,
            product: .app,
            bundleId: "com.example.SwiftUINavigation",
            deploymentTargets: .iOS("16.0"),
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "SwiftUI Navigation",
                "UILaunchScreen": [
                    "UIColorName": "",
                    "UIImageName": ""
                ],
                "CFBundleLocalizations": ["en", "hu"],
                "CFBundleDevelopmentRegion": "en"
            ]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: []
        )
    ]
)
