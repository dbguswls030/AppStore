import ReactorKit
import RxCocoa
import UIKit

final class SearchDetailViewController: UIViewController {
    var disposeBag: DisposeBag
    private let searchDetailView = SearchDetailView()
    private var dataSource: UICollectionViewDiffableDataSource<SearchDetailSection, SearchDetailSectionItem>?

    init(reactor: SearchDetailReactor) {
        disposeBag = DisposeBag()
        super.init(nibName: nil, bundle: nil)
        self.reactor = reactor
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        view = searchDetailView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.prefersLargeTitles = false
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        reactor?.action.onNext(.viewDidAppear)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.navigationBar.prefersLargeTitles = true
    }
}

extension SearchDetailViewController: View {
    func bind(reactor: SearchDetailReactor) {
        bindAction(reactor: reactor)
        bindState(reactor: reactor)
    }

    private func bindAction(reactor: SearchDetailReactor) {
        searchDetailView.moreButton.rx.tap
            .bind { [weak self] in
                self?.searchDetailView.tapMoreButton()
            }
            .disposed(by: disposeBag)
    }

    private func bindState(reactor: SearchDetailReactor) {
        reactor.state.map(\.softwareDisplay)
            .asDriver(onErrorDriveWith: .empty())
            .drive { [weak self] in
                self?.searchDetailView.setDisplay(
                    appIcon: $0.appIcon,
                    title: $0.name,
                    subTitle: $0.artistName,
                    description: $0.description
                )
            }
            .disposed(by: disposeBag)

        reactor.state.map(\.items)
            .asDriver(onErrorJustReturn: [])
            .drive { [weak self] in
                self?.applySnapshot(items: $0)
            }
            .disposed(by: disposeBag)
    }
}

private extension SearchDetailViewController {
    func configure() {
        setDataSource()
    }

    func setDataSource() {
        dataSource = .init(collectionView: searchDetailView.collectionView) { collectionView, indexPath, item in
            switch item {
            case .thumbnail(let url):
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ThumbnailCollectionViewCell.identifier, for: indexPath) as? ThumbnailCollectionViewCell else {
                    return UICollectionViewCell()
                }
                cell.setDisplay(url: url)

                return cell
            }
        }
    }

    func applySnapshot(items: [SearchDetailSectionItem]) {
        var snapshot = NSDiffableDataSourceSnapshot<SearchDetailSection, SearchDetailSectionItem>()
        snapshot.appendSections([.thumbnail])

        snapshot.appendItems(
            items.filter {
                if case .thumbnail = $0 { return true }
                return false
            },
            toSection: .thumbnail
        )

        dataSource?.apply(snapshot)
    }
}
