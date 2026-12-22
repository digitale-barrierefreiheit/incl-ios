import CoreGraphics
import Testing

@testable import DbfUI

/// Segments stand side by side and share the lines between them.
struct SegmentRowTests {
    /// Three segments of different sizes.
    private let sizes = [
        CGSize(width: 60, height: 44), CGSize(width: 100, height: 44), CGSize(width: 80, height: 66),
    ]

    /// The row is as high as its highest segment, and every shared line counts once.
    @Test func sharesLines() {
        let size = SegmentRow(isEqualWidth: false).size(ofRowWith: sizes)
        #expect(size == CGSize(width: 240 - 2 * ChoicePlace.divider, height: 66))
    }

    /// Every segment can be as wide as the widest.
    @Test func makesSegmentsEquallyWide() {
        let size = SegmentRow(isEqualWidth: true).size(ofRowWith: sizes)
        #expect(size.width == 300 - 2 * ChoicePlace.divider)
    }

    /// A row without segments takes no room.
    @Test func vanishesWithoutSegments() {
        #expect(SegmentRow(isEqualWidth: true).size(ofRowWith: []) == .zero)
    }
}
