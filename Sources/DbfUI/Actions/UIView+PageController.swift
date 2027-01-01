import UIKit

/// The way from a view to what holds it.
extension UIView {
    /// What holds the page with this view.
    var pageController: UIViewController? {
        sequence(first: self as UIResponder, next: \.next)
            .first { $0 is UIViewController } as? UIViewController
    }

    /// Whether something stands above the page with this view, such as a question or a sheet.
    var isCovered: Bool {
        pageController?.presentedViewController != nil
    }
}
