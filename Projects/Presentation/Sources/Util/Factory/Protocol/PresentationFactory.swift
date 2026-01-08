import UIKit

public protocol PresentationFactory {
    func makeSearchViewController(viewModel: SearchViewModel) -> UIViewController
}
