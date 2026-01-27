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

    init(viewModel: SearchViewModel) {
        disposeBag = DisposeBag()
        super.init(nibName: nil, bundle: nil)
        self.reactor = viewModel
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
        setDataSource()
    }
}

extension SearchViewController: View {
    func bind(reactor: SearchViewModel) {
        bindAction(reactor: reactor)
        bindState(reactor: reactor)
    }

    private func bindAction(reactor: SearchViewModel) {
        searchView.searchController.searchBar.rx.textDidBeginEditing
            .map { Reactor.Action.tapSearchBar }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

        searchView.tapGesture.rx.event
            .map { _ in Reactor.Action.tapBackground }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)

//        searchView.searchController.searchBar.rx.text
//            .orEmpty
//            .map { Reactor.Action.editSearchText($0) }
//            .asDriver(onErrorDriveWith: .empty())
//            .drive(reactor.action)
//            .disposed(by: disposeBag)

        searchView.searchController.searchBar.rx.searchButtonClicked
            .withLatestFrom(searchView.searchController.searchBar.rx.text.orEmpty)
            .map { Reactor.Action.tapSearchResultButton($0) }
            .asDriver(onErrorDriveWith: .empty())
            .drive(reactor.action)
            .disposed(by: disposeBag)
    }

    private func bindState(reactor: SearchViewModel) {
        reactor.state.map(\.isSearchBarFocused)
            .distinctUntilChanged()
            .asDriver(onErrorJustReturn: false)
            .drive(searchView.searchController.rx.isActive)
            .disposed(by: disposeBag)

        reactor.state.map(\.softwareDisplays)
            .distinctUntilChanged()
            .asDriver(onErrorJustReturn: [])
            .drive { [weak self] in
                self?.applySnapshot(items: $0)
            }
            .disposed(by: disposeBag)

//        reactor.state.map(\.searchedKeywords)
//            .distinctUntilChanged()
//            .asDriver(onErrorJustReturn: [])
//            .drive {
//                print($0)
//            }
//            .disposed(by: disposeBag)
    }
}

private extension SearchViewController {
    func configure() {
        setAttributes()
    }

    func setAttributes() {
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
