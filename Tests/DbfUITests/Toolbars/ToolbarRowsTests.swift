import CoreGraphics
import Testing

@testable import DbfUI

/// Groups and buttons stand side by side, and move to the next row where one is too short.
struct ToolbarRowsTests {
    /// Three parts that need 100, 60 and 80 points.
    private let widths: [CGFloat] = [100, 60, 80]

    /// Finds the places of three parts that are 44 points high.
    ///
    /// - Parameters:
    ///   - rows: The distances, and whether the parts fill their rows.
    ///   - width: The length of a row.
    /// - Returns: The place of each part.
    private func frames(in rows: ToolbarRows, within width: CGFloat) -> [CGRect] {
        rows.frames(ofWidths: widths, within: width) { _, _ in 44 }
    }

    /// As long as there is room, all parts stand in one row.
    @Test func fillsOneRowFirst() {
        let rows = ToolbarRows(gap: 8, rowGap: 16)
        #expect(frames(in: rows, within: 256).map(\.minX) == [0, 108, 176])
        #expect(Set(frames(in: rows, within: 256).map(\.minY)) == [0])
        #expect(Set(frames(in: rows, within: .infinity).map(\.minY)) == [0])
    }

    /// A group gets exactly the width that its buttons need, and keeps them in one row at every text size.
    ///
    /// - Parameter count: The number of buttons.
    @Test(arguments: 2...6)
    func keepsTogetherWhatFitsExactly(count: Int) {
        for textSize in 14...53 {
            let scale = CGFloat(textSize) / 17
            let buttons = Array(repeating: (3 * 44 * scale).rounded() / 3, count: count)
            let group = ToolbarRows(gap: 8 * scale, rowGap: 16)
            let needed = group.frames(ofWidths: buttons, within: .infinity) { _, _ in 44 }[count - 1].maxX
            let places = group.frames(ofWidths: buttons, within: needed) { _, _ in 44 }
            #expect(Set(places.map(\.minY)) == [0])
        }
    }

    /// What does not fit begins the next row.
    @Test func movesOnToTheNextRow() {
        let frames = frames(in: ToolbarRows(gap: 8, rowGap: 16), within: 255)
        #expect(frames.map(\.minX) == [0, 108, 0])
        #expect(frames.map(\.minY) == [0, 0, 60])
        #expect(frames.map(\.width) == widths)
    }

    /// What is wider than a row gets one of its own, and all of it.
    @Test func neverLeavesTheRow() {
        let frames = frames(in: ToolbarRows(gap: 8, rowGap: 16), within: 90)
        #expect(frames.map(\.minX) == [0, 0, 0])
        #expect(frames.map(\.width) == [90, 60, 80])
    }

    /// The parts of a block share their lines and fill every row, so that the block has straight edges.
    @Test func closesBlocks() {
        let frames = frames(in: ToolbarRows(gap: -2, rowGap: -2, fillsRows: true), within: 200)
        #expect(frames[0] == CGRect(x: 0, y: 0, width: 121, height: 44))
        #expect(frames[1] == CGRect(x: 119, y: 0, width: 81, height: 44))
        #expect(frames[2] == CGRect(x: 0, y: 42, width: 200, height: 44))
    }

    /// Nothing is left to share in a row whose length is open.
    @Test func keepsWidthsInAnEndlessRow() {
        let frames = frames(in: ToolbarRows(gap: -2, rowGap: -2, fillsRows: true), within: .infinity)
        #expect(frames.map(\.width) == widths)
    }

    /// All parts of a row are as high as the highest, which learns how much width it has.
    @Test func alignsHeights() {
        let rows = ToolbarRows(gap: 8, rowGap: 16)
        let frames = rows.frames(ofWidths: widths, within: 170) { part, width in part == 1 ? width : 44 }
        #expect(frames.map(\.height) == [60, 60, 44])
        #expect(frames[2].minY == 76)
    }

    /// Without parts, nothing takes room.
    @Test func vanishesWithoutParts() {
        #expect(ToolbarRows(gap: 8, rowGap: 16).frames(ofWidths: [], within: 100) { _, _ in 44 }.isEmpty)
    }
}
