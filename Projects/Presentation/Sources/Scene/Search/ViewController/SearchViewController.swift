import ReactorKit
import RxCocoa
import UIKit

final class SearchViewController: UIViewController {
    private let searchView = SearchView()
    var disposeBag: DisposeBag

    enum Section {
        case main
    }

    private var dataSource: UICollectionViewDiffableDataSource<Section, SoftwareDisplay>?

    init(reactor: SearchReactor) {
        disposeBag = DisposeBag()
        super.init(nibName: nil, bundle: nil)
        self.reactor = reactor
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        view = searchView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
}

extension SearchViewController: View {
    func bind(reactor: SearchReactor) {
        bindAction(reactor: reactor)
        bindState(reactor: reactor)
    }

    private func bindAction(reactor: SearchReactor) {
        searchView.searchController.searchBar.rx.textDidBeginEditing
            .map { Reactor.Action.tapSearchBar }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

        searchView.searchController.searchBar.rx.text
            .orEmpty
            .filter { !$0.isEmpty }
            .distinctUntilChanged()
            .map { Reactor.Action.editSearchText($0) }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

        searchView.searchController.searchBar.rx.text
            .orEmpty
            .filter { $0.isEmpty }
            .map { _ in Reactor.Action.clearSearchBar }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

        searchView.searchController.searchBar.rx.searchButtonClicked
            .withLatestFrom(searchView.searchController.searchBar.rx.text.orEmpty)
            .map { Reactor.Action.tapSearchResultButton($0) }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

        searchView.searchCollectionView.rx.itemSelected
            .map { Reactor.Action.tapSearchResultItem($0) }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

        searchView.tableView.rx.modelSelected(String.self)
            .map { $0 }
            .asDriver(onErrorDriveWith: .empty())
            .drive { [weak self] keyword in
                reactor.action.onNext(.tapSearchResultButton(keyword))
                self?.searchView.searchController.searchBar.text = keyword
            }
            .disposed(by: disposeBag)

        searchView.searchController.searchBar.rx.cancelButtonClicked
            .map { Reactor.Action.tapSearchBarcancelButtonClicked }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)
    }

    private func bindState(reactor: SearchReactor) {
        reactor.state.map(\.isSearchBarFocused)
            .distinctUntilChanged()
            .filter { !$0 }
            .asDriver(onErrorDriveWith: .empty())
            .drive { [weak self] _ in
                self?.searchView.searchController.searchBar.resignFirstResponder()
            }
            .disposed(by: disposeBag)

        reactor.state.map(\.isSearchBarFocused)
            .distinctUntilChanged()
            .map { !$0 }
            .asDriver(onErrorDriveWith: .empty())
            .drive(searchView.tableView.rx.isHidden)
            .disposed(by: disposeBag)

        reactor.state.map(\.softwareDisplays)
            .distinctUntilChanged()
            .asDriver(onErrorJustReturn: [])
            .drive { [weak self] in
                self?.applySnapshot(items: $0)
            }
            .disposed(by: disposeBag)

        reactor.state.map(\.searchedKeywords)
            .distinctUntilChanged()
            .bind(
                to: searchView.tableView.rx.items(
                    cellIdentifier: SearchTableViewCell.identifier,
                    cellType: SearchTableViewCell.self
                )
            ) { _, item, cell in
                cell.setDisplay(appName: item)
            }
            .disposed(by: disposeBag)
    }
}

private extension SearchViewController {
    func configure() {
        setAttributes()
        setDataSource()
    }

    func setAttributes() {
        definesPresentationContext = true
        navigationItem.title = "검색"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.searchController = searchView.searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }

    func setDataSource() {
        dataSource = .init(collectionView: searchView.searchCollectionView) { collectionView, indexPath, item in
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: SearchCollectionViewCell.identifier, for: indexPath) as? SearchCollectionViewCell else { return UICollectionViewCell() }
            cell.setDisplay(
                display: item
            )
            return cell
        }
    }

    func applySnapshot(items: [SoftwareDisplay]) {
        var snapshot = NSDiffableDataSourceSnapshot<Section, SoftwareDisplay>()
        snapshot.appendSections([.main])
        snapshot.appendItems(items, toSection: .main)
        dataSource?.apply(snapshot, animatingDifferences: false)
    }
}
