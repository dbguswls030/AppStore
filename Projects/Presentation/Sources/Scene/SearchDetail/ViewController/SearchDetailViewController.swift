import ReactorKit
import UIKit

final class SearchDetailViewController: UIViewController {
    var disposeBag: DisposeBag
    private let searchDetailView = SearchDetailView()

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

    override func loadView() {
        view = searchDetailView
    }

    init(reactor: SearchDetailReactor) {
        disposeBag = DisposeBag()
        super.init(nibName: nil, bundle: nil)
        self.reactor = reactor
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension SearchDetailViewController: View {
    func bind(reactor: SearchDetailReactor) {
        bindAction(reactor: reactor)
        bindState(reactor: reactor)
    }

    private func bindAction(reactor: SearchDetailReactor) {}

    private func bindState(reactor: SearchDetailReactor) {}
}

private extension SearchDetailViewController {
    func configure() {}
}
