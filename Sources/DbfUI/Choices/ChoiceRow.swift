import SwiftUI

/// One of several possibilities as the row of a list, with a check mark if people have chosen it.
struct ChoiceRow<Value: Hashable>: View {
    /// The possibility.
    let choice: Choice<Value>

    /// Whether people have chosen this possibility.
    let isChosen: Bool

    /// What VoiceOver reads for the name of the possibility.
    let spokenLabel: Text

    /// Chooses this possibility, or takes the choice back.
    let choose: () -> Void

    /// Whether long words need the room of the check mark to stay whole.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the words and the check mark.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space3

    /// The room between the name and its hint.
    @ScaledMetric(relativeTo: .body) private var hintGap = DbfTokens.Sizes.space1

    /// The words at the start of the row and the check mark at its end.
    ///
    /// The check mark always has its place. A choice therefore moves nothing.
    var body: some View {
        ActionButton(action: choose) {
            MarkAtEnd(gap: gap, isRoomScarce: isRoomScarce) {
                words.frame(maxWidth: .infinity, alignment: .leading)
                checkMark
            }
        }
        .buttonStyle(ChoiceRowStyle())
        .disabled(choice.isDisabled)
        .accessibilityInputLabels([choice.label])
        .accessibilityAddTraits(isChosen ? .isSelected : [])
    }

    /// The name, and below it the hint, which VoiceOver reads with the name.
    private var words: some View {
        VStack(alignment: .leading, spacing: hintGap) {
            Text(choice.label)
                .dbfTextStyle(.body)
                .accessibilityLabel(spokenLabel)
            if let hint = choice.hint { HintText(hint) }
        }
    }

    /// The check mark of the system, as in every list of iOS.
    private var checkMark: some View {
        Image(systemName: "checkmark")
            .dbfTextStyle(.label)
            .opacity(isChosen ? 1 : 0)
            .accessibilityHidden(true)
    }
}
