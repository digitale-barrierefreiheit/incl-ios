import SwiftUI

/// Closes the text of a text area that people cannot use.
///
/// SwiftUI only lets no finger into it any more. The tab key of an iPhone still leads there, and whatever
/// people write arrives in the text.
struct ClosedText: ViewModifier {
    /// Whether people can use the text area.
    @Environment(\.isEnabled) private var isEnabled

    /// The place of the text on the page.
    @State private var place = Place()

    /// Closes the text and opens it again, as soon as it is on the page and with every change.
    ///
    /// An app may lead people into the text as soon as it hears that they can use it again. The text has to
    /// be open by then, so it does not wait for a task.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area as it is.
    func body(content: Content) -> some View {
        content
            .marked(as: place)
            .onChange(of: isEnabled) { closeOrOpen() }
            .task(id: isEnabled) {
                guard await place.isOnPage() else { return }
                closeOrOpen()
            }
    }

    /// Closes the text view of the system or opens it, if it is not so already.
    private func closeOrOpen() {
        guard let text = place.textView, text.isEditable != isEnabled else { return }
        text.isEditable = isEnabled
    }
}
