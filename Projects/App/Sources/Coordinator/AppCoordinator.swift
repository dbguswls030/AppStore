import Foundation
import Presentation
import UIKit

final class AppCoordinator: Coordinator {
    weak var parent: Coordinator?
    var child: [Coordinator] = []

    private let window: UIWindow
    private let diContainer: DIContainer
    private let tabBarCoordinatorFactory: TabBarCoordinatorFactory

    init(
        window: UIWindow,
        diContainer: DIContainer
    ) {
        self.window = window
        self.diContainer = diContainer
        tabBarCoordinatorFactory = DefaultTabBarCoordinatorFactory(diContainer: diContainer)
    }

    func start() {
        showTabBar()
    }
}
private extension AppCoordinator {
    func showTabBar() {
        let coordinator = tabBarCoordinatorFactory.makeTabBarCoordinator()
        coordinator.parent = self
        child.append(coordinator)
        coordinator.start()
        window.rootViewController = tabBarCoordinatorFactory.tabBarController
    }
}
