import SwiftUI

/// Tells VoiceOver and Voice Control about a button in a toolbar.
///
/// People can also press it while it can do nothing. The system would call it unavailable only if they could
/// not, so its value says this, and why.
struct SpokenToolbarButton: ViewModifier {
    /// What stands on the button.
    let words: ChoiceWords

    /// Whether the button is on, or nothing if it starts an action.
    var isOn: Bool?

    /// Whether the button can do something now.
    let isAvailable: Bool

    /// A sentence that helps with the button, or says why it can do nothing now.
    let hint: LocalizedStringKey?

    /// Names the button and describes its state.
    ///
    /// - Parameter content: The button.
    /// - Returns: The button, which answers as long as it has something to say.
    func body(content: Content) -> some View {
        content
            .environment(\.isEnabled, isAvailable || hint != nil)
            .accessibilityLabel(words.title)
            .accessibilityInputLabels([words.title])
            .accessibilityValue(state, isEnabled: !isAvailable && hint != nil)
            .helpTag(words.title, isNeeded: words.isSymbolAlone)
            .accessibilityHint(ifPresent: isAvailable ? hint : nil)
    }

    /// The state of a button that can do nothing now.
    private var state: Text {
        Words.unavailable(isOn: isOn, because: Text(hint ?? ""))
    }
}
