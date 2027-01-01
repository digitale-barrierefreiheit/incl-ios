import SwiftUI
import Testing

@testable import DbfUI

/// The distances in a toolbar show which buttons belong together.
struct ToolbarStyleTests {
    /// The measures of a toolbar.
    private struct Measures: Equatable {
        /// The room between its edge and its buttons.
        let margin: CGFloat

        /// The room between two buttons of a group.
        let buttonGap: CGFloat

        /// The room between two groups side by side.
        let groupGap: CGFloat

        /// The room between two rows of groups.
        let rowGap: CGFloat

        /// The width of the line around it.
        let line: CGFloat
    }

    /// Reads the measures of a toolbar.
    ///
    /// - Parameter style: How the toolbar looks.
    /// - Returns: Its measures.
    private func measures(of style: ToolbarStyle) -> Measures {
        Measures(
            margin: style.margin,
            buttonGap: style.buttonGap,
            groupGap: style.groupGap,
            rowGap: style.rowGap,
            line: style.line
        )
    }

    /// In each form, more room lies between two groups than between the buttons of one.
    @Test func keepsTheMeasuresOfTheManual() {
        #expect(
            measures(of: ToolbarStyle(look: .separate))
                == Measures(margin: 14, buttonGap: 8, groupGap: 24, rowGap: 16, line: 0)
        )
        #expect(
            measures(of: ToolbarStyle(look: .inBlocks))
                == Measures(margin: 14, buttonGap: -2, groupGap: 16, rowGap: 16, line: 0)
        )
        #expect(
            measures(of: ToolbarStyle(look: .inFrame))
                == Measures(margin: 6, buttonGap: 4, groupGap: 40, rowGap: 12, line: 2)
        )
    }

    /// In a frame, symbols stand closer together than words, so that three groups fit into a row of a phone.
    @Test func movesSymbolsCloserTogether() {
        #expect(ToolbarStyle(look: .inFrame, labels: .symbols).groupGap == 24)
        #expect(ToolbarStyle(look: .separate, labels: .symbols).groupGap == 24)
    }

    /// With more contrast, every button has its line and the usual distances, and so has the toolbar a line.
    @Test func drawsAllLinesWithMoreContrast() {
        #expect(
            measures(of: ToolbarStyle(look: .inFrame, hasMoreContrast: true))
                == Measures(margin: 14, buttonGap: 8, groupGap: 24, rowGap: 16, line: 2)
        )
        #expect(ToolbarStyle(look: .separate, hasMoreContrast: true).line == 1)
        #expect(ToolbarStyle(look: .inFrame).hidesLines)
        #expect(!ToolbarStyle(look: .inFrame, hasMoreContrast: true).hidesLines)
        #expect(!ToolbarStyle(look: .separate).hidesLines)
    }

    /// Where a line has little room, the distances leave it to the words and no longer grow with them.
    ///
    /// - Parameters:
    ///   - look: The form of the toolbar.
    ///   - buttonGap: The room between two buttons of a group.
    @Test(arguments: [(DbfToolbarLook.separate, 8.0), (.inBlocks, -2), (.inFrame, 8)])
    func leavesNarrowLinesToTheWords(look: DbfToolbarLook, buttonGap: CGFloat) {
        for room in [LineRoom.scarce, .minimal] {
            let style = ToolbarStyle(look: look, room: room, textScale: 2)
            #expect(style.margin == 10)
            #expect(style.buttonGap == buttonGap)
            #expect(style.groupGap == 24)
            #expect(style.rowGap == 24)
        }
    }

    /// Everywhere else, the distances grow with the words, but no line does.
    @Test func growsWithTheWords() {
        let style = ToolbarStyle(look: .separate, textScale: 1.5)
        #expect(style.margin == 20)
        #expect(style.buttonGap == 12)
        #expect(style.groupGap == 36)
        #expect(ToolbarStyle(look: .inBlocks, textScale: 1.5).buttonGap == -2)
    }

    /// Where the buttons have no lines, the one around a segmented button keeps away from the frame of the
    /// toolbar.
    @Test func keepsSegmentsAwayFromTheFrame() {
        #expect(ToolbarStyle(look: .inFrame).segmentMargin == CGSize(width: 8, height: 4))
        #expect(ToolbarStyle(look: .inFrame, hasMoreContrast: true).segmentMargin == .zero)
        #expect(ToolbarStyle(look: .separate).segmentMargin == .zero)
    }

    /// The sentence that says why a button can do nothing has short lines, and its popover fits above the
    /// toolbar.
    @Test func keepsReasonsShort() {
        #expect(ToolbarStyle().reasonWidth == 400)
        #expect(ToolbarStyle(textScale: 1.5).reasonWidth == 600)
        #expect(ToolbarStyle(width: 361).reasonWidth == 329)
        #expect(ToolbarStyle(room: .minimal, textScale: 3, width: 361).reasonWidth == 337)
    }

    /// A symbol alone moves toward the square end of its button, so that it seems to stand in the middle.
    @Test func movesSymbolsTowardTheSquareEnd() {
        let style = ToolbarStyle(look: .separate)
        #expect(style.shift(ofSymbolBetween: .trailing) == -1)
        #expect(style.shift(ofSymbolBetween: .leading) == 1)
        #expect(style.shift(ofSymbolBetween: .horizontal) == 0)
        #expect(ToolbarStyle(look: .inBlocks).shift(ofSymbolBetween: .trailing) == 0)
        #expect(ToolbarStyle(look: .inFrame).shift(ofSymbolBetween: .trailing) == 0)
    }

    /// Between the lines of a block, a finger finds as much room as on any other button.
    @Test func keepsTargetsLargeEnough() {
        #expect(ToolbarStyle(look: .separate).smallestSize == CGSize(width: 44, height: 44))
        #expect(ToolbarStyle(look: .inFrame).smallestSize == CGSize(width: 44, height: 44))
        #expect(ToolbarStyle(look: .inBlocks).smallestSize == CGSize(width: 48, height: 48))
    }
}
