import SwiftUI

/// Lets the return key of a connected keyboard start a new line in a text area, and the tab key lead out of
/// it.
///
/// By itself, SwiftUI sends the form with the return key and writes a tab into the text with the other one.
/// Whoever uses nothing but a keyboard would not get to the next field.
struct WritingKeys: ViewModifier {
    /// What the system tells as soon as people write in any text with several lines.
    private static let beginnings = NotificationCenter.default
        .publisher(for: UITextView.textDidBeginEditingNotification)

    /// The place of the text on the page.
    @State private var place = Place()

    /// Changes what both keys do as soon as people write in the text area.
    ///
    /// Whatever happens there, a text area never sends the form that it stands in.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area as it is.
    func body(content: Content) -> some View {
        content
            .marked(as: place)
            .onReceive(Self.beginnings) { news in
                guard let text = news.object as? UITextView, text === place.textView else { return }
                text.useTextAreaKeys()
            }
            .submitScope()
    }
}
