import SwiftUI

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
