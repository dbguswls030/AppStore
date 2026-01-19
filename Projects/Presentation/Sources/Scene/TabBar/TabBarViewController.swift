import UIKit

final class TabBarViewController: UITabBarController {
    weak var coordinator: Coordinator?

    init(coordinator: Coordinator) {
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
}
private extension TabBarViewController {
    func configure() {
        setAttributes()
    }

    func setAttributes() {
        tabBar.tintColor = .blue
    }
}
