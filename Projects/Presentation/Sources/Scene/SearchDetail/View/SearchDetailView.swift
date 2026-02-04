import Kingfisher
import SnapKit
import UIKit

final class SearchDetailView: UIView {
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.isScrollEnabled = true
        return scrollView
    }()

    private let containerView = UIView()

    private let appIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 20
        return imageView
    }()

    private let infoStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .equalSpacing
        stackView.spacing = 4
        return stackView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.numberOfLines = 2
        label.textColor = .label
        return label
    }()

    private let subTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .regular)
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

    lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewCompositionalLayout { sectionIndex, _ -> NSCollectionLayoutSection? in
            guard let section = SearchDetailSection(rawValue: sectionIndex) else { return nil }
            return self.createLayout(section: section)
        }
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.register(ThumbnailCollectionViewCell.self, forCellWithReuseIdentifier: ThumbnailCollectionViewCell.identifier)
        return collectionView
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.numberOfLines = 3
        label.textColor = .label
        return label
    }()

    let moreButton: UIButton = {
        let button = UIButton()
        button.setTitle("더보기", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        button.backgroundColor = .systemBackground
        return button
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setDisplay(
        appIcon: String,
        title: String,
        subTitle: String,
        description: String
    ) {
        appIconImageView.kf.setImage(with: URL(string: appIcon))
        titleLabel.text = title
        subTitleLabel.text = subTitle
        descriptionLabel.text = description
    }

    func tapMoreButton() {
        descriptionLabel.numberOfLines = 0
        moreButton.isHidden = true
    }
}

private extension SearchDetailView {
    func createLayout(section: SearchDetailSection) -> NSCollectionLayoutSection {
        switch section {
//        case .info: makeInfoLayout()
        case .thumbnail: makeThumbnailLayout()
        }
    }

    func makeInfoLayout() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .fractionalHeight(1.0)
        )

        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(0.3),
            heightDimension: .fractionalHeight(0.3)
        )

        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: groupSize,
            subitems: [item]
        )
        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .continuous
        return section
    }

    private func makeThumbnailLayout() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .fractionalHeight(1.0)
        )

        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(0.57),
            heightDimension: .fractionalHeight(1)
        )

        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: groupSize,
            subitems: [item]
        )

        let section = NSCollectionLayoutSection(group: group)
        section.orthogonalScrollingBehavior = .groupPaging
        section.interGroupSpacing = 8
        section.contentInsets = .init(top: 16, leading: 16, bottom: 16, trailing: 16)
        return section
    }
}

extension SearchDetailView: BaseView {
    func setAttributes() {
        backgroundColor = .systemBackground
    }

    func setHierarchy() {
        [
            titleLabel,
            subTitleLabel
        ].forEach {
            infoStackView.addArrangedSubview($0)
        }

        [
            appIconImageView,
            infoStackView,
            downloadButton,
            collectionView,
            descriptionLabel,
            moreButton
        ].forEach {
            containerView.addSubview($0)
        }

        scrollView.addSubview(containerView)
        addSubview(scrollView)
    }

    func setConstraints() {
        scrollView.snp.makeConstraints { make in
            make.edges.equalTo(safeAreaLayoutGuide)
            make.width.equalToSuperview()
        }

        containerView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalToSuperview()
        }

        appIconImageView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(16)
            make.leading.equalToSuperview().offset(16)
            make.size.equalTo(120)
        }

        infoStackView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(16)
            make.leading.equalTo(appIconImageView.snp.trailing).offset(16)
            make.trailing.equalToSuperview().offset(-16)
            make.bottom.lessThanOrEqualTo(downloadButton.snp.top).offset(-8)
        }

        downloadButton.snp.makeConstraints { make in
            make.leading.equalTo(appIconImageView.snp.trailing).offset(16)
            make.bottom.equalTo(appIconImageView.snp.bottom)
            make.width.equalTo(72)
            make.height.equalTo(32)
        }

        collectionView.snp.makeConstraints { make in
            make.top.equalTo(downloadButton.snp.bottom).offset(16)
            make.directionalHorizontalEdges.equalToSuperview()
            make.height.equalTo(400)
        }

        descriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(collectionView.snp.bottom).offset(16)
            make.directionalHorizontalEdges.equalToSuperview().inset(32)
        }

        moreButton.snp.makeConstraints { make in
            make.trailing.bottom.equalTo(descriptionLabel)
            make.bottom.equalTo(containerView.snp.bottom).offset(-16)
        }
    }
}
