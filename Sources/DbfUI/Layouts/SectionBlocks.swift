import SwiftUI

/// The blocks of a section or a band, one below the other, with the room that sets them apart from their
/// neighbors and from the edges of the window.
struct SectionBlocks<Content: View>: View {
    /// The room that the blocks leave free where lines end, such as for the ring in a band.
    var roomAtEnd: CGFloat = 0

    /// The blocks.
    @ViewBuilder let content: Content

    /// Whether the window is narrow or wide.
    @Environment(\.horizontalSizeClass) private var windowWidth

    /// The room between two blocks.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space6

    /// The blocks and the room around them.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) { content }
            .dbfTextStyle(.body)
            .padding(.trailing, roomAtEnd)
            .modifier(PageWidth())
            .padding(.vertical, verticalRoom)
    }

    /// The room above and below the blocks.
    private var verticalRoom: CGFloat {
        windowWidth == .regular ? DbfTokens.Sizes.layoutSection : DbfTokens.Sizes.layoutSectionNarrow
    }
}
