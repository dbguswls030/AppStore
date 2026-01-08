import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "App",
    targets: [
        .makeTarget(
            name: .App,
            product: .app,
            infoPlist: .extendingDefault(
                with: [
                    "CFBundleDisplayName": "AppStore",
                    "UIUserInterfaceStyle": "Light",
                    "CFBundleShortVersionString": "1.0.0",
                    "CFBundleVersion": "1",
                    "UISupportedInterfaceOrientations": [
                        "UIInterfaceOrientationPortrait"
                    ],
                    "UIApplicationSceneManifest": [
                        "UIApplicationSupportsMultipleScenes": false,
                        "UISceneConfigurations": [
                            "UIWindowSceneSessionRoleApplication": [
                                [
                                    "UISceneConfigurationName": "Default Configuration",
                                    "UISceneDelegateClassName": "$(PRODUCT_MODULE_NAME).SceneDelegate"
                                ]
                            ]
                        ]
                    ],
                    "UILaunchStoryboardName": "LaunchScreen.storyboard",
//                    "CFBundleIconName" : "AppIcon",
                    "ITSAppUsesNonExemptEncryption": false
                ]
            ),
            dependencies: [
                .project(
                    target: "Presentation",
                    path: "../Presentation"
                ),
                .project(
                    target: "Data",
                    path: "../Data"
                )
            ]
        )
    ]
)
