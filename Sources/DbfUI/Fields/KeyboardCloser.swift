import DbfDesign
import SwiftUI

/// Sets a button above the keyboard that puts it away, because the return key starts a new line in a text
/// area.
struct KeyboardCloser: ViewModifier {
    /// The text size up to which all words fit into the bar, also on the narrowest phone.
    ///
    /// They are almost twice as large as usual then. The bar holds a single line and does not grow.
    private static let largestTextSize = DynamicTypeSize.accessibility2

    /// Whether people write in the text area now.
    @FocusState.Binding var isFocused: Bool

    /// The text size that people have chosen.
    ///
    /// By itself, the bar lets its words grow only a little.
    @Environment(\.dynamicTypeSize) private var textSize

    /// Adds the button to the bar of the system above the keyboard.
    ///
    /// - Parameter content: The text area.
    /// - Returns: The text area. Its button is there only while people write in it.
    func body(content: Content) -> some View {
        content.toolbar {
            if isFocused {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button {
                        isFocused = false
                    } label: {
                        words
                    }
                }
            }
        }
    }

    /// The words of the button.
    private var words: some View {
        Text(Words.closeKeyboard)
            .dbfTextStyle(.body)
            .dynamicTypeSize(min(textSize, Self.largestTextSize))
    }
}
