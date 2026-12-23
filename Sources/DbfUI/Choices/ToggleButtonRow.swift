import SwiftUI

/// Several possibilities as toggle buttons, side by side as long as they fit, with their hints.
struct ToggleButtonRow<Value: Hashable>: View {
    /// The possibilities.
    let choices: [Choice<Value>]

    /// The question that the possibilities answer.
    let question: Question

    /// What people have chosen.
    @Binding var selection: Set<Value>

    /// Whether the buttons show no check mark when they are on.
    let isCheckMarkHidden: Bool

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The buttons, each with its hint, and below them what several of them share.
    var body: some View {
        WrappingRow(textScale: textScale) {
            ForEach(choices, id: \.value) { choice in
                ToggleButton(
                    words: words(of: choice),
                    isOn: $selection[contains: choice.value],
                    spokenLabel: question.spoken(Text(choice.label)),
                    hint: choice.hint
                )
                .disabled(choice.isDisabled)
                HintList([choice.hint], except: sharedHints)
            }
            HintList(sharedHints)
        }
    }

    /// The hints that several possibilities have.
    private var sharedHints: [LocalizedStringKey] {
        HintList.shared(by: choices.map(\.hint))
    }

    /// What stands on a button.
    ///
    /// - Parameter choice: The possibility.
    /// - Returns: The words and their symbol.
    private func words(of choice: Choice<Value>) -> ChoiceWords {
        ChoiceWords(title: choice.label, icon: choice.icon, isCheckMarkHidden: isCheckMarkHidden)
    }
}
