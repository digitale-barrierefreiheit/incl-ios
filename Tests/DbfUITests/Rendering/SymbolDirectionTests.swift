import DbfDesign
import SwiftUI
import Testing

@testable import DbfUI

/// Symbols that point somewhere follow the reading direction.
@MainActor
struct SymbolDirectionTests {
    /// The arrow of „Rückgängig“ points to the start of a line, and is round at the other end.
    ///
    /// - Parameters:
    ///   - direction: The reading direction.
    ///   - isRoundAtTheLeft: Whether the arrow is round at its left end.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [(LayoutDirection.leftToRight, false), (.rightToLeft, true)])
    func pointsToTheStartOfTheLine(direction: LayoutDirection, isRoundAtTheLeft: Bool) throws {
        let symbol = DbfSymbol(.undo, size: 24).environment(\.layoutDirection, direction)
        let picture = try #require(Picture(of: symbol))
        #expect(picture.isDrawn(in: CGRect(x: 2, y: 13, width: 4, height: 3)) == isRoundAtTheLeft)
        #expect(picture.isDrawn(in: CGRect(x: 18, y: 13, width: 4, height: 3)) != isRoundAtTheLeft)
    }
}
