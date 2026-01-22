import UIKit

final class SearchCoordinator: Coordinator {
    weak var parent: Coordinator?
    var child: [Coordinator] = []

    private let navigationController: UINavigationController
    private let diContainer: DIContainer

    init(
        navigationController: UINavigationController,
        diContainer: DIContainer
    ) {
        self.navigationController = navigationController
        self.diContainer = diContainer
    }

    func start() {
        showSearch()
    }
}
private extension SearchCoordinator {
    func showSearch() {
        let viewModel = SearchViewModel(searchSoftwareUseCase: diContainer.makeSearchSoftwareUseCase())
        let vc = SearchViewController(viewModel: viewModel)
        navigationController.setViewControllers([vc], animated: false)
    }
}
