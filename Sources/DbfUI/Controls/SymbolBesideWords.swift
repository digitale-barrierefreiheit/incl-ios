import SwiftUI

/// Sets a symbol before the words of a control.
struct SymbolBesideWords: LabelStyle {
    /// Draws the symbol and the words.
    ///
    /// - Parameter configuration: The symbol and the words.
    /// - Returns: Both in a row.
    func makeBody(configuration: Configuration) -> some View {
        SymbolRow(label: configuration)
    }
}

/// A symbol and the words behind it.
private struct SymbolRow: View {
    /// The symbol and the words.
    let label: LabelStyleConfiguration

    /// The room between the symbol and the words.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Both in a row.
    ///
    /// VoiceOver reads only the words.
    var body: some View {
        HStack(spacing: gap) {
            label.icon.accessibilityHidden(true)
            label.title
        }
    }
}
