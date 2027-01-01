import SwiftUI

/// The words that a carousel says by itself.
extension Words {
    /// Says which item of a carousel people see.
    ///
    /// - Parameters:
    ///   - number: The number of the item, beginning with one.
    ///   - total: How many items there are.
    ///   - item: The word for an item, such as „Folie“.
    /// - Returns: The words below the items, such as „Folie 7 von 13“.
    static func number(_ number: Int, of total: Int, named item: String) -> String {
        String(localized: "\(item) \(number) von \(total)", bundle: .module)
    }

    /// Says which items of a carousel people see side by side.
    ///
    /// - Parameters:
    ///   - first: The number of the first one, beginning with one.
    ///   - last: The number of the last one.
    ///   - total: How many items there are.
    /// - Returns: The words below the items, such as „2 bis 4 von 5“.
    static func numbers(from first: Int, through last: Int, of total: Int) -> String {
        String(localized: "\(first) bis \(last) von \(total)", bundle: .module)
    }

    /// Says what has come into view in a carousel.
    ///
    /// - Parameters:
    ///   - number: The number of the item, such as „Folie 7 von 13“.
    ///   - description: What the item shows.
    /// - Returns: Both in one sentence.
    static func introduction(_ number: String, to description: String) -> String {
        String(localized: "\(number): \(description)", bundle: .module)
    }
}
