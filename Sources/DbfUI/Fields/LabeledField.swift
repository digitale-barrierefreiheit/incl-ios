import SwiftUI

/// A field below its question.
///
/// VoiceOver reads the question, the hint and the error message at the field itself, so it skips the visible
/// texts.
struct LabeledField<Field: View>: View {
    /// What the field asks.
    let question: Question

    /// Whether people write in the field now, if they can write there at all.
    var focus: FocusState<Bool>.Binding?

    /// The field.
    @ViewBuilder let field: () -> Field

    /// The room between the question and the field.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The question and the field, with a bar beside both if the answer is wrong.
    ///
    /// A tap on the question also starts to write.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            QuestionText(question: question)
                .onTapGesture { focus?.wrappedValue = true }
                .accessibilityHidden(true)
            field()
        }
        .takingNeededHeight()
        .dbfReadingWidth()
        .modifier(ErrorBar(isVisible: question.error != nil))
    }
}
