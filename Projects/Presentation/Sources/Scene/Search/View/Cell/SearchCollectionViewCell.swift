import Kingfisher
import SnapKit
import UIKit

final class SearchCollectionViewCell: UICollectionViewCell {
    static let identifier: String = "SearchCollectionViewCell"

    private let appIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        return imageView
    }()

    private let infoStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 4
        return stackView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .secondaryLabel
        return label
    }()

    private let ratingStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 4
        return stackView
    }()

    private let ratingStarView = RatingStarStackView()

    private let ratingCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .secondaryLabel
        return label
    }()

    private let downloadButton: UIButton = {
        let button = UIButton()
        button.setTitle("받기", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        button.backgroundColor = .systemGray6
        button.layer.cornerRadius = 14
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
        return button
    }()

    private let thumbnailStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 4
        stackView.distribution = .fillEqually
        return stackView
    }()

    private let leftThumbnailImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        return imageView
    }()

    private let centerThumbnailImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        return imageView
    }()

    private let rightThumbnailImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        appIconImageView.image = nil
        [
            leftThumbnailImageView,
            centerThumbnailImageView,
            rightThumbnailImageView
        ].forEach {
            $0.image = nil
        }
    }

    func setDisplay(display: SoftwareDisplay) {
        appIconImageView.kf.setImage(with: URL(string: display.appIcon))
        titleLabel.text = display.name
        descriptionLabel.text = display.artistName
        ratingCountLabel.text = display.userRatingCount
        ratingStarView.setRating(rating: display.appRatingStar)

        if !display.screenshotUrls.isEmpty {
            showThumbnailImages(urls: display.screenshotUrls)
        } else {
            removeThumbnailStackView()
        }
    }

    private func showThumbnailImages(urls: [String]) {
        contentView.addSubview(thumbnailStackView)

        [
            leftThumbnailImageView,
            centerThumbnailImageView,
            rightThumbnailImageView
        ].forEach {
            thumbnailStackView.addArrangedSubview($0)
        }

        infoStackView.snp.remakeConstraints { make in
            make.top.equalToSuperview().inset(16)
            make.bottom.equalTo(thumbnailStackView.snp.top).offset(-12)
            make.leading.equalTo(appIconImageView.snp.trailing).offset(12)
            make.trailing.equalTo(downloadButton.snp.leading).offset(-12)
        }

        thumbnailStackView.snp.makeConstraints { make in
            make.directionalHorizontalEdges.equalToSuperview().inset(16)
            make.bottom.equalToSuperview().offset(-16)
            make.height.equalTo(leftThumbnailImageView.snp.width).multipliedBy(1.8)
        }

        [
            leftThumbnailImageView,
            centerThumbnailImageView,
            rightThumbnailImageView
        ].enumerated().forEach { index, imageView in
            imageView.kf.setImage(with: URL(string: urls[index]))
        }
    }

    private func removeThumbnailStackView() {
        thumbnailStackView.arrangedSubviews.forEach {
            $0.removeFromSuperview()
        }

        infoStackView.snp.remakeConstraints { make in
            make.directionalVerticalEdges.equalToSuperview().inset(16)
            make.leading.equalTo(appIconImageView.snp.trailing).offset(12)
            make.trailing.equalTo(downloadButton.snp.leading).offset(-12)
        }

        thumbnailStackView.removeFromSuperview()
    }
}

extension SearchCollectionViewCell: BaseView {
    func setAttributes() {
        backgroundColor = .systemBackground
    }

    func setHierarchy() {
        [
            appIconImageView,
            infoStackView,
            downloadButton
        ].forEach {
            contentView.addSubview($0)
        }

        [
            titleLabel,
            descriptionLabel,
            ratingStackView
        ].forEach {
            infoStackView.addArrangedSubview($0)
        }

        [
            ratingStarView,
            ratingCountLabel
        ].forEach {
            ratingStackView.addArrangedSubview($0)
        }
    }

    func setConstraints() {
        appIconImageView.snp.makeConstraints { make in
            make.centerY.equalTo(infoStackView)
            make.leading.equalToSuperview().offset(16)
            make.size.equalTo(60)
        }

        downloadButton.snp.makeConstraints { make in
            make.centerY.equalTo(infoStackView)
            make.trailing.equalToSuperview().offset(-16)
            make.width.equalTo(72)
            make.height.equalTo(32)
        }

        infoStackView.snp.makeConstraints { make in
            make.directionalVerticalEdges.equalToSuperview().inset(16)
            make.leading.equalTo(appIconImageView.snp.trailing).offset(12)
            make.trailing.equalTo(downloadButton.snp.leading).offset(-12)
        }

        ratingStarView.snp.makeConstraints { make in
            make.height.equalTo(15)
            make.width.equalTo(ratingStarView.snp.height).multipliedBy(3)
        }
    }
}
