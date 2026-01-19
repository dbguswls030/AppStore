import Presentation
import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    private let diContainer: DIContainer
    private var appCoordinator: AppCoordinator?

    override init() {
        diContainer = DefaultDIContainer()
    }

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: windowScene)
        self.window = window

        appCoordinator = AppCoordinator(
            window: window,
            diContainer: diContainer
        )
        appCoordinator?.start()

        window.makeKeyAndVisible()
    }
}
