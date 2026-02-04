import SnapKit
import UIKit

final class SearchTableViewCell: UITableViewCell {
    static let identifier: String = "SearchTableViewCell"

    private let searchImageView: UIImageView = {
        var imageView = UIImageView()
        imageView.image = UIImage(systemName: "magnifyingglass")
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .label
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setDisplay(appName: String) {
        titleLabel.text = appName
    }
}

extension SearchTableViewCell: BaseView {
    func setAttributes() {
        selectionStyle = .none
        backgroundColor = .systemBackground
    }

    func setHierarchy() {
        [
            searchImageView,
            titleLabel
        ].forEach {
            addSubview($0)
        }
    }

    func setConstraints() {
        searchImageView.snp.makeConstraints { make in
            make.directionalVerticalEdges.equalToSuperview().inset(10)
            make.leading.equalToSuperview().offset(16)
            make.width.equalTo(searchImageView.snp.height)
        }

        titleLabel.snp.makeConstraints { make in
            make.directionalVerticalEdges.equalToSuperview().inset(10)
            make.leading.equalTo(searchImageView.snp.trailing).offset(16)
            make.trailing.equalToSuperview().offset(-16)
        }
    }
}
