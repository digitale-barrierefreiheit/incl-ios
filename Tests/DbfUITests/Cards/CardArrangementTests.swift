import CoreGraphics
import Testing

@testable import DbfUI

/// Cards stand side by side where there is room, and none stands alone in a row.
struct CardArrangementTests {
    /// The number of columns follows from the number of cards and the width of the list.
    ///
    /// - Parameters:
    ///   - count: How many cards the list has.
    ///   - width: The width of the list.
    ///   - columns: How many cards stand side by side.
    @Test(arguments: [
        (2, 607, 1), (2, 608, 2), (2, 1200, 2),
        (3, 608, 1), (3, 928, 3),
        (4, 608, 2), (4, 1151, 2), (4, 1152, 4),
        (5, 927, 1), (5, 928, 3),
        (6, 608, 2), (6, 928, 3),
    ])
    func followsTheWidth(count: Int, width: CGFloat, columns: Int) {
        #expect(CardArrangement(of: count, within: width).columns == columns)
    }

    /// No row holds a single card beside empty places.
    ///
    /// - Parameter count: How many cards the list has.
    @Test(arguments: 2...6)
    func leavesNoCardAlone(count: Int) {
        for width in stride(from: CGFloat(100), to: 1400, by: 50) {
            let arrangement = CardArrangement(of: count, within: width)
            let rows = arrangement.rows(of: count)
            #expect(rows.reduce(0) { $0 + $1.count } == count)
            #expect(arrangement.columns == 1 || rows.allSatisfy { $0.count > 1 })
        }
    }
}
