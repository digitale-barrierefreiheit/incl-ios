import CoreGraphics
import SwiftUI
import Testing

@testable import DbfUI

/// A page can bring a title back to where it stood in the window.
struct TitlePlaceTests {
    /// The height of the window.
    private static let windowHeight: CGFloat = 800

    /// The height of the title.
    private static let titleHeight: CGFloat = 100

    /// Finds the place of a title.
    ///
    /// - Parameter distance: How far the title stands below the upper edge of the window.
    /// - Returns: The place, or nothing if nobody sees the title.
    private func place(at distance: CGFloat) -> UnitPoint? {
        let window = CGRect(x: 0, y: -distance, width: 400, height: Self.windowHeight)
        return UnitPoint(ofTitleWithHeight: Self.titleHeight, in: window)
    }

    /// The place counts from the upper edge of the window to its lower one.
    @Test func countsFromEdgeToEdge() {
        #expect(place(at: 0)?.y == 0)
        #expect(place(at: 350)?.y == 0.5)
        #expect(place(at: 700)?.y == 1)
    }

    /// A title of which people see only a piece is whole afterwards.
    @Test func bringsAPieceBackAsAWhole() {
        #expect(place(at: -40)?.y == 0)
        #expect(place(at: 760)?.y == 1)
    }

    /// The page does not move for a title that nobody sees, such as one that the app itself has opened.
    @Test func ignoresATitleOutsideOfTheWindow() {
        #expect(place(at: -100) == nil)
        #expect(place(at: 800) == nil)
    }

    /// A title that is higher than the window keeps its beginning in it.
    @Test func showsTheBeginningOfAHighTitle() {
        let window = CGRect(x: 0, y: -20, width: 400, height: 80)
        #expect(UnitPoint(ofTitleWithHeight: Self.titleHeight, in: window)?.y == 0)
    }
}
