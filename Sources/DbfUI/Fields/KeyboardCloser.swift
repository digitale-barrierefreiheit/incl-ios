import SwiftUI

/// Sets a button above the keyboard that puts it away, because the return key starts a new line in a text
/// area.
struct KeyboardCloser: ViewModifier {
    /// Whether people write in the text area now.
    @FocusState.Binding var isFocused: Bool

    /// Adds the button to the bar of the system above the keyboard.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area. Its button is there only while people write in it.
    func body(content: Content) -> some View {
        content.toolbar {
            if isFocused {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button(Words.closeKeyboard) { isFocused = false }
                }
            }
        }
    }
}
