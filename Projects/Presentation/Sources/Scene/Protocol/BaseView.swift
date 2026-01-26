import UIKit

protocol BaseView where Self: UIView {
    func configure()
    func setAttributes()
    func setHierarchy()
    func setConstraints()
}
extension BaseView {
    func configure() {
        setAttributes()
        setHierarchy()
        setConstraints()
    }
}
