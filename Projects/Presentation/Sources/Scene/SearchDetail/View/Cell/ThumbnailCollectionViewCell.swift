import Kingfisher
import SnapKit
import UIKit

final class ThumbnailCollectionViewCell: UICollectionViewCell {
    static let identifier: String = "ThumbnailCollectionViewCell"

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 14
        return imageView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setDisplay(url: String) {
        imageView.kf.setImage(with: URL(string: url))
    }
}

extension ThumbnailCollectionViewCell: BaseView {
    func setAttributes() {
        backgroundColor = .systemBackground
    }

    func setHierarchy() {
        addSubview(imageView)
    }

    func setConstraints() {
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}
