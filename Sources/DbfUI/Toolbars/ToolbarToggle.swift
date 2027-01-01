import SwiftUI

/// A toggle of the system that looks like a button in a toolbar.
struct ToolbarToggle: View {
    /// What stands on the button.
    let words: ChoiceWords

    /// Whether the button is on.
    @Binding var isOn: Bool

    /// A sentence that helps with the button, or says why it can do nothing now.
    let hint: LocalizedStringKey?

    /// Whether only VoiceOver reads the sentence, because the app shows it for several buttons.
    let isHintHidden: Bool

    /// Whether the button can do something now.
    @Environment(\.isEnabled) private var isAvailable

    /// The button.
    var body: some View {
        let reason = isHintHidden ? nil : hint
        Toggle(isOn: $isOn) { Text(words.title) }
            .toggleStyle(ToolbarToggleStyle(words: words, isAvailable: isAvailable, reason: reason))
            .accessibilityAddTraits(.isToggle)
            .modifier(SpokenToolbarButton(words: words, isOn: isOn, isAvailable: isAvailable, hint: hint))
    }
}

/// Draws a toggle of the system as a button in a toolbar.
private struct ToolbarToggleStyle: ToggleStyle {
    /// What stands on the button.
    let words: ChoiceWords

    /// Whether the button can do something now.
    let isAvailable: Bool

    /// Why the button can do nothing now, if people see it here.
    let reason: LocalizedStringKey?

    /// Draws the toggle.
    ///
    /// - Parameter configuration: Whether the toggle is on.
    /// - Returns: The button.
    func makeBody(configuration: Configuration) -> some View {
        ToolbarControl(
            words: words,
            roundedEnds: .horizontal,
            isOn: configuration.isOn,
            isAvailable: isAvailable,
            reason: reason
        ) {
            configuration.isOn.toggle()
        }
    }
}
