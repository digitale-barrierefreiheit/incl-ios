import SwiftUI

/// Several possibilities as the rows of a list, with a line above, between and below them.
struct ChoiceList<Value: Hashable>: View {
    /// The possibilities.
    let choices: [Choice<Value>]

    /// The question that the possibilities answer.
    let question: Question

    /// Whether people have chosen a possibility.
    let isChosen: (Value) -> Bool

    /// Chooses a possibility, or takes the choice back.
    let choose: (Value) -> Void

    /// The rows below each other.
    var body: some View {
        VStack(spacing: 0) {
            Separator()
            ForEach(choices, id: \.value) { choice in
                ChoiceRow(
                    choice: choice,
                    isChosen: isChosen(choice.value),
                    spokenLabel: question.spoken(Text(choice.label))
                ) {
                    choose(choice.value)
                }
                Separator()
            }
        }
    }
}
