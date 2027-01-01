import SwiftUI

/// Names what people have chosen but do not see among the options, because it does not fit their search.
struct ChosenBesides: View {
    /// The names of these options.
    let names: [String]

    /// The room above the names.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space4

    /// The room between the names and what stands before them.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space1

    /// The names, which VoiceOver reads together.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            Text(verbatim: Words.alreadyChosen).foregroundStyle(.dbf(.textMuted))
            ChosenNames(names: names.map { Text(verbatim: $0) }).foregroundStyle(.dbf(.text))
        }
        .dbfTextStyle(.body)
        .dbfReadingWidth()
        .padding(.vertical, margin)
        .accessibilityElement(children: .combine)
    }
}
