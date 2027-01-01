import SwiftUI

/// A bar between the words that say what goes on and how far it is.
///
/// VoiceOver reads all of it as one element. Voice Control, Switch Control and a keyboard pass it over,
/// because nobody can press it.
struct BarInWords: View {
    /// What goes on.
    let label: LocalizedStringResource

    /// How much is done, from 0 to 1.
    let share: Double

    /// How much is done, in words.
    let valueText: LocalizedStringResource

    /// The room between the parts.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The parts below each other.
    ///
    /// All figures are equally wide, so that the words behind them stay in their place.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            Text(label).dbfTextStyle(.button)
            ProgressBar(share: share)
            Text(valueText).monospacedDigit().dbfTextStyle(.body)
        }
        .withoutLinks(in: .text)
        .modifier(LineWidth(DbfTokens.Measures.setting))
        .accessibilityElement()
        .accessibilityLabel(Text(label))
        .accessibilityValue(Text(valueText))
        .accessibilityRespondsToUserInteraction(false)
    }
}
