import SwiftUI

/// The order in which people come to the fields of a form: line by line, as they read them.
struct FieldOrder {
    /// The direction in which people read.
    let direction: LayoutDirection

    /// Tells whether people come to a field before another one.
    ///
    /// - Parameters:
    ///   - field: Where the field stands.
    ///   - other: Where the other one stands on the same page.
    /// - Returns: Whether it stands above the other one, or before it if both stand side by side.
    func puts(_ field: CGRect, before other: CGRect) -> Bool {
        if field.maxY <= other.minY { return true }
        if other.maxY <= field.minY { return false }
        return direction == .leftToRight ? field.minX < other.minX : field.maxX > other.maxX
    }
}
