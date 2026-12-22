import SwiftUI

/// Keeps the content of a page away from the edges of the window, and together in the middle of a very wide
/// one.
struct PageWidth: ViewModifier {
    /// Whether the window is narrow or wide.
    @Environment(\.horizontalSizeClass) private var windowWidth

    /// The width of the widest page, with its margins.
    @ScaledMetric(relativeTo: .body) private var widest = DbfTokens.Sizes.layoutPageMax

    /// Adds the margins.
    ///
    /// - Parameter content: The content of the page.
    /// - Returns: The content on the lines on which all content of the page starts and ends.
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, margin)
            .frame(maxWidth: widest)
            .frame(maxWidth: .infinity)
    }

    /// The room beside the content.
    private var margin: CGFloat {
        windowWidth == .regular ? DbfTokens.Sizes.layoutGutter : DbfTokens.Sizes.layoutGutterNarrow
    }
}
