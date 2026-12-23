import SwiftUI

/// Marks a field or a group whose answer is wrong with a bar in the margin beside it.
///
/// The field keeps its width and its place, so it stays in line with the others.
struct ErrorBar: ViewModifier {
    /// Whether the bar is there.
    let isVisible: Bool

    /// Whether the window is narrow or wide.
    @Environment(\.horizontalSizeClass) private var windowWidth

    /// Draws the bar.
    ///
    /// It is always there and only becomes transparent, because SwiftUI ignores the alignment of a view that
    /// stands in a condition.
    ///
    /// - Parameter content: The field or the group.
    /// - Returns: The field or the group with the bar outside of its bounds.
    func body(content: Content) -> some View {
        content.overlay(alignment: .leading) {
            Rectangle()
                .fill(.dbf(.error))
                .frame(width: DbfTokens.Sizes.borderAccent)
                .opacity(isVisible ? 1 : 0)
                .alignmentGuide(.leading) { [distance] _ in distance }
        }
    }

    /// The distance from the start of the bar to the field: the width of the bar and the gap, which is larger
    /// where the margin of the page is.
    private var distance: CGFloat {
        DbfTokens.Sizes.borderAccent
            + (windowWidth == .regular ? DbfTokens.Sizes.space3 : DbfTokens.Sizes.space2)
    }
}
