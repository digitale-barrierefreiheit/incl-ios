import SwiftUI
import Testing

@testable import DbfUI

/// The place of the focus on the screen tells on which card people are.
struct ItemRowTests {
    /// Five cards of 200 points, 20 points apart, of which people have moved the list on by one.
    ///
    /// - Parameter direction: The direction in which people read.
    /// - Returns: The cards.
    private func row(_ direction: LayoutDirection = .leftToRight) -> ItemRow {
        let isMirrored = direction == .rightToLeft
        return ItemRow(
            frame: CGRect(x: isMirrored ? -340 : -120, y: 300, width: 1080, height: 150),
            visibleFrame: CGRect(x: 100, y: 292, width: 420, height: 166),
            step: 220,
            direction: direction
        )
    }

    /// Whatever stands on a card belongs to it, such as the title or a link.
    ///
    /// - Parameters:
    ///   - middle: How far from the left edge the middle of the element with the focus stands.
    ///   - card: The place of the card.
    @Test(arguments: [(110, 1), (300, 1), (330, 2), (510, 2)])
    func knowsTheCard(middle: CGFloat, card: Int) {
        #expect(row().item(around: CGRect(x: middle - 5, y: 350, width: 10, height: 20)) == card)
    }

    /// From right to left, the cards go on to the left.
    ///
    /// - Parameters:
    ///   - middle: How far from the left edge the middle of the element with the focus stands.
    ///   - card: The place of the card.
    @Test(arguments: [(510, 1), (330, 1), (290, 2), (110, 2)])
    func knowsTheCardFromRightToLeft(middle: CGFloat, card: Int) {
        let element = CGRect(x: middle - 5, y: 350, width: 10, height: 20)
        #expect(row(.rightToLeft).item(around: element) == card)
    }

    /// An arrow beside the list stands on none, although a card that nobody sees goes on behind it, and
    /// neither do the dots below.
    ///
    /// - Parameter element: Where the arrow stands, or the dots.
    @Test(arguments: [
        CGRect(x: 536, y: 353, width: 44, height: 44),
        CGRect(x: 40, y: 353, width: 44, height: 44),
        CGRect(x: 100, y: 470, width: 420, height: 12),
    ])
    func leavesOutWhatStandsAround(element: CGRect) {
        #expect(row().item(around: element) == nil)
    }
}
