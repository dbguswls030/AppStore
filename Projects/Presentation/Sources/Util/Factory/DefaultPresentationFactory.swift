import UIKit

public final class DefaultPresentationFactory: PresentationFactory {
    public init() { }

    public func makePresentation() -> UIViewController {
        SearchViewController()
    }
}
