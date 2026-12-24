import SwiftUI

/// Draws a toggle of the system as a toggle button.
struct ToggleButtonStyle: ToggleStyle {
    /// What stands on the toggle button.
    let words: ChoiceWords

    /// Whether a pointer rests on the toggle button.
    let isUnderPointer: Bool

    /// Draws the toggle button.
    ///
    /// - Parameter configuration: The words of the toggle, and whether it is on.
    /// - Returns: The toggle button.
    func makeBody(configuration: Configuration) -> some View {
        ActionButton {
            configuration.isOn.toggle()
        } label: {
            configuration.label
        }
        .buttonStyle(
            ChoiceButtonStyle(words: words, isOn: configuration.isOn, isUnderPointer: isUnderPointer)
        )
    }
}
