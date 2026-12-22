import SwiftUI

/// What people hear and say about a field.
extension View {
    /// Lets VoiceOver read everything about a field at the field itself, and Voice Control find it by its
    /// visible name.
    ///
    /// - Parameter question: What the field asks.
    /// - Returns: The field with its name and its hint.
    func accessibilityQuestion(_ question: Question) -> some View {
        accessibilityLabel(question.spokenLabel)
            .accessibilityInputLabels([question.label])
            .accessibilityHint(ifPresent: question.hint)
    }
}
