import SwiftUI

/// How a list arranges its cards in the width that it has.
struct CardArrangement: Equatable {
    /// How many cards stand side by side.
    let columns: Int

    /// Arranges cards.
    ///
    /// The cards get as many columns as have room, but only so many that no card stands alone in a row.
    ///
    /// - Parameters:
    ///   - count: How many cards the list has.
    ///   - width: The width of the list, as it would be at the default text size.
    init(of count: Int, within width: CGFloat) {
        columns =
            if width >= DbfTokens.Sizes.containerCardsFour, count == 4 {
                4
            } else if width >= DbfTokens.Sizes.containerCardsThree, [3, 5, 6].contains(count) {
                3
            } else if width >= DbfTokens.Sizes.containerCardsTwo, [2, 4, 6].contains(count) {
                2
            } else {
                1
            }
    }

    /// Divides cards into rows.
    ///
    /// - Parameter count: How many cards the list has.
    /// - Returns: The places of the cards in each row.
    func rows(of count: Int) -> [Range<Int>] {
        stride(from: 0, to: count, by: columns).map { $0..<min($0 + columns, count) }
    }
}
