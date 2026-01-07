import UIKit

public protocol PresentationFactory {
    func makePresentation() -> UIViewController
}
