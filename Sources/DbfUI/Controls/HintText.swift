import SwiftUI

/// A sentence that helps with a control, or says why nobody can use it.
///
/// It is quieter than the control, so that it reads as a remark.
struct HintText: View {
    /// The sentence.
    private let hint: LocalizedStringKey

    /// The width of a line that is easy to read.
    @ScaledMetric(relativeTo: .body) private var lineWidth =
        DbfTokens.Measures.reading * DbfTokens.Sizes.textSizeBody

    /// Writes a sentence.
    ///
    /// - Parameter hint: The sentence.
    init(_ hint: LocalizedStringKey) {
        self.hint = hint
    }

    /// The sentence as running text.
    var body: some View {
        ReadingLines(width: lineWidth) {
            Text(hint)
                .dbfTextStyle(.body)
                .foregroundStyle(.dbf(.textMuted))
        }
    }
}
