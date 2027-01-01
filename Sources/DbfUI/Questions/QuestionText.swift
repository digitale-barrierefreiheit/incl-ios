import SwiftUI

/// Shows a question, and below it the hint and the error message.
struct QuestionText: View {
    /// The question.
    let question: Question

    /// Whether the question is the title of a page.
    var isTitle = false

    /// The font of the word for what is optional, which steps back behind the question.
    @StyledFont(.body) private var plainFont: Font

    /// The room between the question and the hint.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space1

    /// The texts below each other.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            label
                .dbfTextStyle(.label)
                .withoutLinks(in: .text)
                .accessibilityAddTraits(isTitle ? .isHeader : [])
            if let hint = question.hint { HintText(hint) }
            if let error = question.error { ErrorText(message: error).padding(.top, gap) }
        }
    }

    /// The question, with a word that people may leave the answer empty.
    private var label: Text {
        guard question.isOptional else { return Text(question.label) }
        return Text("\(Text(question.label)) \(Text(verbatim: Words.optional).font(plainFont))")
    }
}
