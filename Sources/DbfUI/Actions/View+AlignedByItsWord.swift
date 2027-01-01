import SwiftUI

/// The place of a quiet button below a text.
extension View {
    /// Lets a quiet button begin with its word, as the text above it does.
    ///
    /// Nobody sees the surface of such a button, so its word would otherwise seem to stand further inside.
    ///
    /// - Returns: The button, which reaches out of its place by the room before its word.
    func alignedByItsWord() -> some View {
        modifier(WordAtStart())
    }
}

/// Takes back the room before the word of a quiet button.
private struct WordAtStart: ViewModifier {
    /// The room between the frame and the word.
    @ScaledMetric(relativeTo: .body) private var margin = ButtonFace.quietMargin

    /// Moves the button.
    ///
    /// - Parameter content: The button.
    /// - Returns: The button with its word at the beginning of its place.
    func body(content: Content) -> some View {
        content.padding(.leading, -margin - DbfTokens.Sizes.borderControl)
    }
}
