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
        let reactor = SearchReactor(
            searchSoftwareUseCase: diContainer.makeSearchSoftwareUseCase(),
            saveSearchKeywordUseCase: diContainer.makeSaveSearchKeywordUseCase(),
            fetchSearchedKeywordsUseCase: diContainer.makeFetchSearchedKeywordsUseCase()
        )
        reactor.showDetail = { [weak self] display in
            self?.showSearchDetail(display: display)
        }
        let vc = SearchViewController(reactor: reactor)
        navigationController.setViewControllers([vc], animated: false)
    }

    func showSearchDetail(display: SoftwareDisplay) {
        let reactor = SearchDetailReactor(softwareDisplay: display)
        let vc = SearchDetailViewController(reactor: reactor)
        navigationController.pushViewController(vc, animated: true)
    }
}
