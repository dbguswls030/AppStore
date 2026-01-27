import UIKit

protocol BaseView {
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
