import SwiftUI

/// The question above its options on a page of their own, as the title of this page.
///
/// An error message stands in the form, where the answer is missing.
struct PageQuestion: View {
    /// The question.
    let question: Question

    /// The room above the question.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space4

    /// The question with its hint.
    var body: some View {
        QuestionText(question: question.withoutError, isTitle: true)
            .dbfReadingWidth()
            .padding(.top, margin)
    }
}
