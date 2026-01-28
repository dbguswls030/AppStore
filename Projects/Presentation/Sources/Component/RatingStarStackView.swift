import SnapKit
import UIKit

final class RatingStarStackView: UIStackView {
    private var starImageViews: [UIImageView] = []

    override init(frame: CGRect) {
        super.init(frame: .zero)
        configure()
    }

    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func setRating(rating: Float) {
        let normalizedRating = max(0.0, min(5.0, rating))
        let filledStarCount = Int(normalizedRating)
        let partialStarValue = normalizedRating - Float(filledStarCount)
        for (index, imageView) in starImageViews.enumerated() {
            if index < filledStarCount {
                imageView.image = UIImage(systemName: "star.fill")?.withRenderingMode(.alwaysTemplate)
            } else if index == filledStarCount && partialStarValue > 0 {
                imageView.image = createPartialStar(value: partialStarValue)
            } else {
                imageView.image = UIImage(systemName: "star")?.withRenderingMode(.alwaysTemplate)
            }
            imageView.tintColor = .systemGray
        }
    }

    private func createPartialStar(value: Float) -> UIImage? {
        guard let emptyStar = UIImage(systemName: "star")?.withRenderingMode(.alwaysTemplate), let filledStar = UIImage(systemName: "star.fill")?.withRenderingMode(.alwaysTemplate) else {
            return nil
        }

        let size = emptyStar.size
        let renderer = UIGraphicsImageRenderer(size: size)
        let image = renderer.image { context in
            emptyStar.withTintColor(.systemGray).draw(at: .zero)

            let filledRect = CGRect(
                x: 0,
                y: 0,
                width: size.width * CGFloat(value),
                height: size.height
            )
            context.clip(to: filledRect)
            filledStar.withTintColor(.systemGray).draw(at: .zero)
        }
        return image
    }
}
extension RatingStarStackView: BaseView {
    func setAttributes() {
        axis = .horizontal
        distribution = .fillEqually
        spacing = 0
        alignment = .center
    }

    func setHierarchy() {
        (0..<5).forEach { _ in
            let imageView = UIImageView()
            imageView.contentMode = .scaleAspectFit
            imageView.translatesAutoresizingMaskIntoConstraints = false
            addArrangedSubview(imageView)
            starImageViews.append(imageView)
        }
    }

    func setConstraints() {}
}
