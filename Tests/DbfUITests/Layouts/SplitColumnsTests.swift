import CoreGraphics
import Testing

@testable import DbfUI

/// Two blocks share a wide page, and stand below each other on a narrow one.
struct SplitColumnsTests {
    /// The blocks at the default text size.
    private let columns = SplitColumns(textScale: 1)

    /// The columns fill the page in the proportion 2 : 3 with a gap between them.
    @Test func dividesAWidePage() {
        let widths = columns.widths(within: 1064)
        #expect(widths == [400, 600])
        let frames = columns.frames(of: widths.map { CGSize(width: $0, height: 100) }, within: 1064)
        #expect(frames[1].minX == 464)
        #expect(frames[1].maxX == 1064)
        #expect(frames[1].minY == 0)
    }

    /// A tablet held upright has room for two columns.
    @Test func dividesAPageOnATablet() {
        #expect(columns.widths(within: 696) == [252.8, 379.2])
    }

    /// On a narrow page, both blocks take the whole width.
    @Test func stacksOnANarrowPage() {
        let widths = columns.widths(within: 400)
        #expect(widths == [400, 400])
        let frames = columns.frames(of: widths.map { CGSize(width: $0, height: 100) }, within: 400)
        #expect(frames[1].origin == CGPoint(x: 0, y: 132))
    }

    /// Large text needs a wider page for two columns.
    @Test func followsTheTextSize() {
        #expect(SplitColumns(textScale: 2).widths(within: 1064) == [1064, 1064])
    }
}
