import SwiftUI
import UIKit

/// Leaves every finger on a text area to the page.
///
/// A text area shows all of its text, so nobody has to scroll in it. But the system sometimes makes it a
/// fraction of a point lower than its text. The first finger then only moves the text by this fraction, and
/// the page stays where it is.
struct PageScrolling: ViewModifier {
    /// The place of the text on the page.
    @State private var place = Place()

    /// Finds the text view of the system as soon as it is on the page.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area as it is.
    func body(content: Content) -> some View {
        content
            .marked(as: place)
            .task {
                guard await place.isOnPage() else { return }
                place.textView?.panGestureRecognizer.isEnabled = false
            }
    }
}

/// The text view of the system at a place.
extension Place {
    /// The text view that fills the place.
    ///
    /// The nearest one counts, because another page may lie behind this one, such as behind a sheet.
    fileprivate var textView: UITextView? {
        guard let mark else { return nil }
        return sequence(first: mark, next: \.superview).lazy
            .compactMap { $0.textView(behind: mark) }
            .first
    }
}

/// The text views among the parts of a view.
extension UIView {
    /// Finds the text view that stands where a mark stands.
    ///
    /// - Parameter mark: The mark.
    /// - Returns: The text view, or nothing if this view has none there.
    fileprivate func textView(behind mark: UIView) -> UITextView? {
        let center = mark.convert(CGPoint(x: mark.bounds.midX, y: mark.bounds.midY), to: self)
        if let view = self as? UITextView, view.bounds.contains(center) { return view }
        return subviews.lazy.compactMap { $0.textView(behind: mark) }.first
    }
}
