import SwiftUI

/// A sentence that helps with a control, or says why nobody can use it.
struct HintText: View {
    /// The sentence.
    private let hint: LocalizedStringKey

    /// The color of the sentence.
    private let color: DbfColorRole

    /// The width of a line that is easy to read.
    @ScaledMetric(relativeTo: .body) private var lineWidth =
        DbfTokens.Measures.reading * DbfTokens.Sizes.textSizeBody

    /// Writes a sentence.
    ///
    /// - Parameters:
    ///   - hint: The sentence.
    ///   - color: The color. Beside a label, a hint steps back.
    init(_ hint: LocalizedStringKey, color: DbfColorRole = .textMuted) {
        self.hint = hint
        self.color = color
    }

    /// The sentence as running text.
    var body: some View {
        ReadingLines(width: lineWidth) {
            Text(hint)
                .dbfTextStyle(.body)
                .foregroundStyle(.dbf(color))
        }
    }
}
