import UIKit

final public class DefaultPresentationFactory: PresentationFactory {
    public init() { }

    public func makePresentation() -> UIViewController {
        SearchViewController()
    }
}
