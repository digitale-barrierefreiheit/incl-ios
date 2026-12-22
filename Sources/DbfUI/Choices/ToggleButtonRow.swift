import SwiftUI

/// Several possibilities as toggle buttons, side by side as long as they fit.
struct ToggleButtonRow<Value: Hashable>: View {
    /// The possibilities.
    let choices: [Choice<Value>]

    /// The question that the possibilities answer.
    let question: Question

    /// What people have chosen.
    @Binding var selection: Set<Value>

    /// Whether the buttons show no check mark when they are on.
    let isCheckMarkHidden: Bool

    /// The room between two buttons.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space4

    /// The room between the buttons and the hints below them.
    @ScaledMetric(relativeTo: .body) private var hintGap = DbfTokens.Sizes.space2

    /// The buttons, and their hints below them.
    var body: some View {
        VStack(alignment: .leading, spacing: hintGap) {
            WrappingRow(gap: gap) {
                ForEach(choices, id: \.value) { choice in
                    ToggleButton(
                        words: words(of: choice),
                        isOn: $selection[contains: choice.value],
                        spokenLabel: question.spoken(Text(choice.label)),
                        hint: choice.hint
                    )
                    .disabled(choice.isDisabled)
                }
            }
            ChoiceHints(choices.map(\.hint))
        }
    }

    /// What stands on a button.
    ///
    /// - Parameter choice: The possibility.
    /// - Returns: The words and their symbol.
    private func words(of choice: Choice<Value>) -> ChoiceWords {
        ChoiceWords(title: choice.label, icon: choice.icon, isCheckMarkHidden: isCheckMarkHidden)
    }
}
