import UIKit

public protocol TabBarCoordinatorFactory {
    var tabBarController: UITabBarController { get }
    func makeTabBarCoordinator() -> Coordinator
}
