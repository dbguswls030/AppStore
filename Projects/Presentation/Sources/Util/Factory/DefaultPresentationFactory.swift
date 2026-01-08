import Domain
import UIKit

public final class DefaultPresentationFactory: PresentationFactory {
    public init() { }

    public func makeSearchViewController(viewModel: SearchViewModel) -> UIViewController {
        SearchViewController(viewModel: viewModel)
    }
}
