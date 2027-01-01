import UIKit

/// The place of a view as assistive apps count it.
extension UIView {
    /// Where the view stands on the screen, or nowhere if it is in no window.
    ///
    /// The way leads through the window. In a test that runs without an app, UIKit knows no screen and tells
    /// every place as the view itself counts it, so that all views would seem to stand at the same one.
    var frameOnScreen: CGRect {
        guard let window else { return .null }
        return UIAccessibility.convertToScreenCoordinates(convert(bounds, to: window), in: window)
    }
}
