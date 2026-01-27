import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "Presentation",
    targets: [
        .makeTarget(
            name: .Presentation,
            product: .framework,
            dependencies: [
                .project(
                    target: "Domain",
                    path: "../Domain"
                ),
                .external(name: "RxSwift"),
                .external(name: "RxCocoa"),
                .external(name: "SnapKit"),
                .external(name: "ReactorKit"),
                .external(name: "Kingfisher")
            ]
        )
    ]
)
