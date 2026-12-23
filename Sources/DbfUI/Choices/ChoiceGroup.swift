import SwiftUI

/// A question with several possibilities.
///
/// VoiceOver also names the question when somebody touches one of them directly.
struct ChoiceGroup<Choices: View>: View {
    /// What the group asks.
    let question: Question

    /// How the group stands in a form.
    ///
    /// Possibilities in one row are like a field.
    var formPart = FormPart.group

    /// The possibilities.
    @ViewBuilder let choices: Choices

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The question, and the possibilities below it.
    var body: some View {
        VStack(alignment: .leading, spacing: distance) {
            QuestionText(question: question)
            choices
        }
        .takingNeededHeight()
        .dbfReadingWidth()
        .modifier(ErrorBar(isVisible: question.error != nil))
        .accessibilityElement(children: .contain)
        .accessibilityLabel(question.name)
        .containerValue(\.formPart, formPart)
    }

    /// The room between the question and the possibilities.
    private var distance: CGFloat {
        textScale * formPart.roomAboveAnswers(hasError: question.error != nil)
    }
}
