import CoreGraphics
import Testing

@testable import DbfUI

/// Controls move to the next line like words where a line is full.
struct WrappingRowTests {
    /// The row of the tests.
    private let row = WrappingRow(gap: 8)

    /// Two controls stand side by side as long as both fit.
    @Test func fillsALine() {
        let sizes = [CGSize(width: 100, height: 44), CGSize(width: 92, height: 44)]
        let frames = row.frames(of: sizes, within: 200)
        #expect(frames.map(\.origin) == [CGPoint(x: 0, y: 0), CGPoint(x: 108, y: 0)])
    }

    /// The next line starts below the highest control of the line before.
    @Test func startsANewLine() {
        let sizes = [
            CGSize(width: 100, height: 66), CGSize(width: 50, height: 44), CGSize(width: 100, height: 44),
        ]
        let frames = row.frames(of: sizes, within: 200)
        #expect(frames.map(\.origin) == [CGPoint(x: 0, y: 0), CGPoint(x: 108, y: 0), CGPoint(x: 0, y: 74)])
    }

    /// Nothing takes room in a row without controls.
    @Test func vanishesWithoutControls() {
        #expect(row.frames(of: [], within: 200).isEmpty)
    }
}
