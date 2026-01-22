import ReactorKit
import RxCocoa
import UIKit

final class SearchViewController: UIViewController {
    private let searchView = SearchView()
    var disposeBag: DisposeBag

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
            .bind(to: reactor.action)
            .disposed(by: disposeBag)

        searchView.tapGesture.rx.event
            .map { _ in Reactor.Action.tapBackground }
            .bind(to: reactor.action)
            .disposed(by: disposeBag)

        searchView.searchController.searchBar.rx.text
            .orEmpty
            .map { Reactor.Action.editSearchText($0) }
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
}
