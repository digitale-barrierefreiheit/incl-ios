import SwiftUI

/// Lets VoiceOver say that people cannot use a text area.
///
/// SwiftUI says so of every field with a single line, but never of one with several. While the text area is
/// disabled, a field with a single line therefore speaks for it, which nobody sees.
struct SpokenAvailability: ViewModifier {
    /// What people have written.
    let text: String

    /// What the text area asks.
    let question: Question

    /// Whether people can use the text area.
    @Environment(\.isEnabled) private var isEnabled

    /// Puts the other field in the place of the text area for VoiceOver.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area as it is.
    func body(content: Content) -> some View {
        content
            .accessibilityHidden(!isEnabled)
            .overlay { if !isEnabled { fieldForVoiceOver } }
    }

    /// The field that speaks for the text area.
    private var fieldForVoiceOver: some View {
        Color.clear.accessibilityRepresentation {
            TextField(text: .constant(text)) { Text(question.label) }.accessibilityQuestion(question)
        }
    }
}
