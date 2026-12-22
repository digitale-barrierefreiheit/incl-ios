import SwiftUI

/// The text of a field that people can read and copy, but not change.
struct ReadOnlyText: View {
    /// The text.
    let text: String

    /// What the field asks.
    let question: Question

    /// The text without a frame, because nobody can write there.
    ///
    /// VoiceOver reads it after the question.
    var body: some View {
        Text(verbatim: text)
            .dbfTextStyle(.body)
            .foregroundStyle(.dbf(.text))
            .textSelection(.enabled)
            .frame(maxWidth: .infinity, minHeight: DbfTokens.Sizes.targetIos, alignment: .leading)
            .accessibilityQuestion(question)
            .accessibilityValue(Text(verbatim: text))
    }
}
