import Presentation
import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    let presentationFactory: PresentationFactory
    let diContainer: DIContainer

    override init() {
        presentationFactory = DefaultPresentationFactory()
        diContainer = DefaultDIContainer()
    }

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = presentationFactory.makeSearchViewController(viewModel: diContainer.makeSearchViewModel())
        window?.makeKeyAndVisible()
        print("SceneDelegate")
    }
}
