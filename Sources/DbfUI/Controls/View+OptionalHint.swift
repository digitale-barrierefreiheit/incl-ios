import SwiftUI

/// Hints that not every control has.
extension View {
    /// Lets VoiceOver read a hint after a control, if there is one.
    ///
    /// - Parameter hint: The hint.
    /// - Returns: The control with exactly this hint, or without any.
    func accessibilityHint(ifPresent hint: LocalizedStringKey?) -> some View {
        accessibilityHint(hint.map { Text($0) } ?? Text(verbatim: ""))
    }
}
