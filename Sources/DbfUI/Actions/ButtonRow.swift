import SwiftUI

/// Buttons side by side as long as they fit, with their hints below all of them.
///
/// Between two buttons, nobody would see to which of them a hint belongs.
struct ButtonRow<Content: View>: View {
    /// The buttons.
    @ViewBuilder let content: Content

    /// The hints that the buttons leave to the row.
    @Environment(\.hintsBelowRow) private var hintsBelowRow

    /// The room between two buttons, and between them and their hints.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space4

    /// The buttons in a row or in a column, and their hints.
    ///
    /// In a row, each button is as wide as its words need, also if it would fill a line of its own.
    var body: some View {
        Group(subviews: content) { buttons in
            let hints = buttons.compactMap(\.containerValues.visibleHint)
            VStack(alignment: .leading, spacing: gap) {
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: gap) { buttons }
                        .fixedSize(horizontal: true, vertical: false)
                    VStack(alignment: .leading, spacing: gap) { buttons }
                }
                HintList(hints.filter(hintsBelowRow.contains).map(\.text), gap: DbfTokens.Sizes.space4)
            }
        }
        .takingNeededHeight()
    }
}
