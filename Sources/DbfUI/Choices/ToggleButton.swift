import SwiftUI

/// A toggle of the system that looks like a button.
struct ToggleButton: View {
    /// What stands on the button.
    let words: ChoiceWords

    /// Whether the button is on.
    @Binding var isOn: Bool

    /// What VoiceOver reads for the name of the button.
    let spokenLabel: Text

    /// A sentence that VoiceOver reads after the name.
    let hint: LocalizedStringKey?

    /// Whether a pointer rests on the button.
    @State private var isUnderPointer = false

    /// The button.
    ///
    /// VoiceOver knows its name from the toggle. If it found the words inside as well, it would offer a
    /// second action with this name.
    var body: some View {
        Toggle(isOn: $isOn) { ChoiceLabel(words: words).accessibilityHidden(true) }
            .toggleStyle(ToggleButtonStyle(words: words, isUnderPointer: isUnderPointer))
            .onHover { isUnderPointer = $0 }
            .accessibilityLabel(spokenLabel)
            .accessibilityInputLabels([words.title])
            .accessibilityAddTraits(.isToggle)
            .helpTag(words.title, isNeeded: words.isSymbolAlone)
            .accessibilityHint(ifPresent: hint)
    }
}
