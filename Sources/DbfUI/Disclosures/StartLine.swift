import SwiftUI

/// Draws a line at the start of a text, which shows where the text ends.
struct StartLine: ViewModifier {
    /// Whether the line is there.
    let isVisible: Bool

    /// The room between the line and the text.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space4

    /// Draws the line.
    ///
    /// - Parameter content: The text.
    /// - Returns: The text behind the line, or as it is.
    func body(content: Content) -> some View {
        if isVisible {
            content
                .padding(.leading, gap + DbfTokens.Sizes.borderControl)
                .overlay(alignment: .leading) {
                    Rectangle().fill(.dbf(.borderControl)).frame(width: DbfTokens.Sizes.borderControl)
                }
        } else {
            content
        }
    }
}
