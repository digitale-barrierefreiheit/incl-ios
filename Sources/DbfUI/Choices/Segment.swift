import SwiftUI

/// One of the possibilities of a segmented button.
struct Segment<Value: Hashable>: View {
    /// The possibility.
    let choice: Choice<Value>

    /// Whether this possibility is the chosen one.
    let isChosen: Bool

    /// Whether the chosen segment shows no check mark.
    let isCheckMarkHidden: Bool

    /// The place of the segment among the others.
    let place: ChoicePlace

    /// What VoiceOver reads for the name of the segment.
    let spokenLabel: Text

    /// A sentence that VoiceOver reads after the name.
    let hint: LocalizedStringKey?

    /// Chooses this possibility.
    let choose: () -> Void

    /// Whether a pointer rests on the segment.
    @State private var isUnderPointer = false

    /// The segment.
    ///
    /// Nothing happens on the chosen one, because nobody can choose it again.
    var body: some View {
        Button {
            choose()
        } label: {
            ChoiceLabel(words: words)
        }
        .buttonStyle(style)
        .disabled(choice.isDisabled)
        .onHover { isUnderPointer = $0 }
        .accessibilityLabel(spokenLabel)
        .accessibilityInputLabels([choice.label])
        .accessibilityAddTraits(isChosen ? .isSelected : [])
        .helpTag(choice.label, isNeeded: words.isSymbolAlone)
        .accessibilityHint(ifPresent: hint)
        .zIndex(layer)
    }

    /// What stands on the segment.
    private var words: ChoiceWords {
        ChoiceWords(
            title: choice.label,
            icon: choice.icon,
            isLabelHidden: choice.isLabelHidden,
            isCheckMarkHidden: isCheckMarkHidden
        )
    }

    /// How the segment looks.
    private var style: ChoiceButtonStyle {
        ChoiceButtonStyle(
            words: words,
            isOn: isChosen,
            isUnderPointer: isUnderPointer,
            place: place,
            isResponsive: !isChosen
        )
    }

    /// Which segment draws the line that it shares with a neighbor: the one below a pointer, then one that
    /// people can use, then a gray one.
    private var layer: Double {
        guard !choice.isDisabled else { return 0 }
        return isUnderPointer ? 2 : 1
    }
}
