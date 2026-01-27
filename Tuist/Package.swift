// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings(
        productTypes: [
            "ReactorKit": .framework,
            "RxSwift": .framework,
            "RxCocoa": .framework,
            "RxRelay": .framework,
            "RxCocoaRuntime" : .framework
        ]
    )
#endif

let package = Package(
    name: "AppStore",
    dependencies: [
        .package(url: "https://github.com/SnapKit/SnapKit", exact: "5.7.1"),
        .package(url: "https://github.com/ReactorKit/ReactorKit", exact: "3.2.0"),
        .package(url: "https://github.com/ReactiveX/RxSwift", exact: "6.9.1"),
        .package(url: "https://github.com/onevcat/Kingfisher", exact: "8.6.2")
    ]
)
