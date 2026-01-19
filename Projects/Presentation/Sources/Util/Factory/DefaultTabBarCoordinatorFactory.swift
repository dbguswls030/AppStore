import UIKit

public final class DefaultTabBarCoordinatorFactory: TabBarCoordinatorFactory {
    public var tabBarController: UITabBarController
    private let tabBarCoordinator: TabBarCoordinator

    public init(diContainer: DIContainer) {
        tabBarCoordinator = TabBarCoordinator(diContainer: diContainer)
        tabBarController = tabBarCoordinator.tabBarController
    }

    public func makeTabBarCoordinator() -> Coordinator {
        tabBarCoordinator
    }
}
