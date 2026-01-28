import Foundation
import UIKit

final class TabBarCoordinator: Coordinator {
    weak var parent: Coordinator?
    var child: [Coordinator] = []

    let diContainer: DIContainer

    lazy var tabBarController: UITabBarController = {
        TabBarViewController(coordinator: self)
    }()

    init(diContainer: DIContainer) {
        self.diContainer = diContainer
    }

    func start() {
        showTabBar()
    }
}

private extension TabBarCoordinator {
    func showTabBar() {
        let tabBarItems = TabBarItem.allCases
        let navigationControllers = tabBarItems.map { makeNavigationController(item: $0) }

        tabBarController.setViewControllers(navigationControllers, animated: false)

        let coordinators = navigationControllers.map { generateCoordinator(navigationController: $0) }

        coordinators
            .compactMap { $0 }
            .forEach {
                $0.parent = self
                child.append($0)
                $0.start()
            }
    }

    func makeNavigationController(item: TabBarItem) -> UINavigationController {
        let navigationController = UINavigationController()
        let tabBarItem = UITabBarItem(
            title: item.title,
            image: item.icon,
            tag: item.tag
        )
        navigationController.tabBarItem = tabBarItem
        navigationController.navigationBar.tintColor = .systemBlue
        navigationController.setNavigationBarHidden(false, animated: false)
        return navigationController
    }

    func generateCoordinator(navigationController: UINavigationController) -> Coordinator? {
        guard let item = TabBarItem(index: navigationController.tabBarItem.tag) else { return nil }
        var coordinator: Coordinator?
        switch item {
        case .today: coordinator = nil
        case .game: coordinator = nil
        case .app: coordinator = nil
        case .arcade: coordinator = nil
        case .search: coordinator = makeSearchCoordinator(navigationController: navigationController)
        }
        return coordinator
    }

    func makeSearchCoordinator(navigationController: UINavigationController) -> SearchCoordinator {
        let coordinator = SearchCoordinator(
            navigationController: navigationController,
            diContainer: diContainer
        )
        return coordinator
    }
}
