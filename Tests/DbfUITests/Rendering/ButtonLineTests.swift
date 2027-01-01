import SwiftUI
import Testing

@testable import DbfUI

/// People find the beginning of each line on a button.
@MainActor
struct ButtonLineTests {
    /// The lines of a quiet button begin below each other, because nobody sees its surface.
    ///
    /// - Throws: An error if the button does not have two lines.
    @Test func alignsTheLinesOfAQuietButton() throws {
        #expect(try abs(indentOfSecondLine(on: .quiet)) < 1)
    }

    /// The lines of other buttons stand in the middle of their surface.
    ///
    /// - Parameter variant: How much weight the button has.
    /// - Throws: An error if the button does not have two lines.
    @Test(arguments: [DbfButtonVariant.primary, .secondary])
    func centersTheLinesOfOtherButtons(variant: DbfButtonVariant) throws {
        #expect(try indentOfSecondLine(on: variant) > DbfTokens.Sizes.space4)
    }

    /// Below a text, a quiet button begins with its word, and nobody sees the room before it.
    ///
    /// - Throws: An error if there is no picture of the button.
    @Test func alignsTheWordOfAQuietButton() throws {
        let button = Button("Mehr dazu") {}.buttonStyle(.dbfQuiet)
        let (usual, aligned) = (Picture(of: button), Picture(of: button.alignedByItsWord()))
        let start = CGRect(x: 0, y: 0, width: 2, height: DbfTokens.Sizes.targetIos)
        #expect(try #require(usual).isDrawn(in: start) == false)
        #expect(try #require(aligned).isDrawn(in: start))
        #expect(try #require(aligned).isDrawn(in: start.offsetBy(dx: -3, dy: 0)) == false)
    }

    /// Measures how much further inside the short second line of a button begins than the first one.
    ///
    /// - Parameter variant: How much weight the button has.
    /// - Returns: The distance.
    /// - Throws: An error if the button does not have two lines.
    private func indentOfSecondLine(on variant: DbfButtonVariant) throws -> CGFloat {
        let button = DbfButton("Formular drucken\noder teilen", variant: variant) {}
        let starts = SeenWords(in: button, pixelsPerPoint: 3).startsOfLines
        try #require(starts.count == 2)
        return starts[1] - starts[0]
    }
}
