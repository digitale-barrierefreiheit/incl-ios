import UIKit

/// The text view of the system at a place.
extension Place {
    /// The text view that fills the place.
    var textView: UITextView? { mark?.textViewInFront }
}

/// The text view in front of another view.
extension UIView {
    /// The text view that fills the place of this view and stands in front of it.
    ///
    /// The nearest one counts, because another page may lie behind this one, such as behind a sheet.
    var textViewInFront: UITextView? {
        for container in sequence(first: self, next: \.superview) {
            if let text = container.textView(inFrontOf: self) { return text }
        }
        return nil
    }

    /// Finds the text view in this view that stands where another view stands.
    ///
    /// - Parameter mark: The other view.
    /// - Returns: The text view, or nothing if this view has none there.
    private func textView(inFrontOf mark: UIView) -> UITextView? {
        let center = mark.convert(CGPoint(x: mark.bounds.midX, y: mark.bounds.midY), to: self)
        if let text = self as? UITextView, text.bounds.contains(center) { return text }
        for part in subviews {
            if let text = part.textView(inFrontOf: mark) { return text }
        }
        return nil
    }
}
