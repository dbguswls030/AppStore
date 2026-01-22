import SnapKit
import UIKit

final class SearchView: UIView {
    var searchController: UISearchController = {
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchBar.placeholder = "게임, 웹, 스토리 등"
        searchController.searchBar.setValue("취소", forKey: "cancelButtonText")
        searchController.obscuresBackgroundDuringPresentation = false
        return searchController
    }()

    let tapGesture = UITapGestureRecognizer()

    override init(frame: CGRect) {
        super.init(frame: .zero)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension SearchView: BaseView {
    func setAttributes() {
        backgroundColor = .systemBackground
        addGestureRecognizer(tapGesture)
    }

    func setHierarchy() {}

    func setConstraints() {}
}
