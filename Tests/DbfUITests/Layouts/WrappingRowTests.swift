import CoreGraphics
import Testing

@testable import DbfUI

/// Controls move to the next line like words where a line is full, and people see what each hint is about.
struct WrappingRowTests {
    /// A row in which only what does not fit moves to the next line.
    private let row = WrappingRow(textScale: 1)

    /// A row in which every control gets a line of its own as soon as one does not fit.
    private let undividedRow = WrappingRow(textScale: 1, wrapsAllAtOnce: true)

    /// Creates a control.
    ///
    /// - Parameters:
    ///   - width: Its width.
    ///   - height: Its height, by default the smallest one for a finger.
    /// - Returns: The part of a row.
    private func control(_ width: CGFloat, height: CGFloat = 44) -> WrappingRow.Part {
        WrappingRow.Part(size: CGSize(width: width, height: height), idealWidth: width)
    }

    /// A hint as wide as the row.
    ///
    /// - Parameter width: The width of the row.
    /// - Returns: The part of a row.
    private func hint(_ width: CGFloat) -> WrappingRow.Part {
        WrappingRow.Part(size: CGSize(width: width, height: 20), idealWidth: width, isHint: true)
    }

    /// Two controls stand side by side as long as both fit.
    @Test func fillsALine() {
        for anyRow in [row, undividedRow] {
            let frames = anyRow.frames(of: [control(100), control(84)], within: 200)
            #expect(frames.map(\.origin) == [CGPoint(x: 0, y: 0), CGPoint(x: 116, y: 0)])
        }
    }

    /// The next line starts below the highest control of the line before.
    @Test func startsANewLine() {
        let frames = row.frames(of: [control(100, height: 66), control(50), control(100)], within: 200)
        #expect(frames.map(\.origin) == [CGPoint(x: 0, y: 0), CGPoint(x: 116, y: 0), CGPoint(x: 0, y: 82)])
    }

    /// In a row that stays undivided, no control stands alone in the second line.
    ///
    /// - Parameter width: The length of a line.
    @Test(arguments: [40, 99, 100, 200, 281, 282, 400] as [CGFloat])
    func wrapsAllAtOnce(width: CGFloat) {
        let frames = undividedRow.frames(of: [control(100), control(50), control(100)], within: width)
        let isRow = width >= 282
        #expect(frames.map(\.minX) == (isRow ? [0, 116, 182] : [0, 0, 0]))
        #expect(frames.map(\.minY) == (isRow ? [0, 0, 0] : [0, 60, 120]))
    }

    /// Creates a control that fills a line of its own.
    ///
    /// - Parameters:
    ///   - line: The length of the line.
    ///   - idealWidth: The width that its words need.
    /// - Returns: The part of a row.
    private func control(filling line: CGFloat, idealWidth: CGFloat) -> WrappingRow.Part {
        WrappingRow.Part(size: CGSize(width: line, height: 44), idealWidth: idealWidth)
    }

    /// A control that fills a line of its own leaves room for others that fit beside it.
    @Test func makesRoomForOthers() {
        let narrow = control(filling: 200, idealWidth: 92)
        let wide = control(filling: 200, idealWidth: 93)
        for anyRow in [row, undividedRow] {
            let sideBySide = anyRow.frames(of: [narrow, narrow], within: 200)
            #expect(sideBySide.map(\.width) == [92, 92])
            #expect(sideBySide.map(\.minX) == [0, 108])
            let belowEachOther = anyRow.frames(of: [wide, wide], within: 200)
            #expect(belowEachOther.map(\.width) == [200, 200])
            #expect(belowEachOther.map(\.minY) == [0, 60])
        }
    }

    /// Words only move to a second line in a control that has a line of its own.
    @Test func keepsWordsTogetherBesideOthers() {
        let long = WrappingRow.Part(size: CGSize(width: 140, height: 66), idealWidth: 250)
        for anyRow in [row, undividedRow] {
            #expect(anyRow.frames(of: [long, control(40)], within: 200).map(\.minY) == [0, 82])
        }
    }

    /// In a line that hardly has room for a word, a control that fills it stands alone.
    ///
    /// Others stay side by side, such as those that show only a symbol.
    ///
    /// - Parameter textScale: How large the person reads.
    @Test(arguments: [1, 2] as [CGFloat])
    func leavesNarrowLinesToSingleControls(textScale: CGFloat) {
        for (width, isColumn) in [(160 * textScale - 1, true), (160 * textScale, false)] {
            for wrapsAllAtOnce in [false, true] {
                let anyRow = WrappingRow(textScale: textScale, wrapsAllAtOnce: wrapsAllAtOnce)
                let filling = control(filling: width, idealWidth: 40)
                let frames = anyRow.frames(of: [filling, filling], within: width)
                #expect(frames.map(\.width) == (isColumn ? [width, width] : [40, 40]))
                #expect(frames.map(\.minY) == [0, isColumn ? 44 + 16 * textScale : 0])
                #expect(anyRow.frames(of: [control(40), control(40)], within: width).last?.minY == 0)
            }
        }
    }

    /// Below several controls in one line, nobody would see to which of them a hint between them belongs.
    ///
    /// All hints stand below the last line there, in the order of their controls.
    @Test func setsHintsBelowTheRow() {
        for anyRow in [row, undividedRow] {
            let parts = [control(100), hint(200), control(84), hint(200)]
            let frames = anyRow.frames(of: parts, within: 200)
            #expect(frames.map(\.minX) == [0, 0, 116, 0])
            #expect(frames.map(\.minY) == [0, 52, 0, 80])
        }
        let lines = row.frames(of: [control(100), hint(200), control(84), control(150)], within: 200)
        #expect(lines.map(\.minY) == [0, 112, 0, 60])
    }

    /// Where every control has a line of its own, its hint stands directly below it.
    ///
    /// What several controls share stands below the last of them.
    @Test func setsHintsBelowTheirControls() {
        for anyRow in [row, undividedRow] {
            let parts = [control(100), hint(120), control(84), hint(120), hint(120)]
            let frames = anyRow.frames(of: parts, within: 120)
            #expect(frames.allSatisfy { $0.minX == 0 })
            #expect(frames.map(\.minY) == [0, 52, 88, 140, 168])
        }
    }

    /// Distances grow with the text.
    @Test func growsWithTheText() {
        let parts = [control(184), control(184), hint(400)]
        let frames = WrappingRow(textScale: 2).frames(of: parts, within: 400)
        #expect(frames.map(\.origin) == [.zero, CGPoint(x: 216, y: 0), CGPoint(x: 0, y: 60)])
    }

    /// Nothing takes room in a row without controls.
    @Test func vanishesWithoutControls() {
        #expect(row.frames(of: [], within: 200).isEmpty)
    }
}
