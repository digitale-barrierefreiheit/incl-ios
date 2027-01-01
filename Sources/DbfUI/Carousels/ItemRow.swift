import SwiftUI

/// The items of a carousel side by side, as they stand on the screen.
struct ItemRow {
    /// All items, also those that nobody sees now.
    let frame: CGRect

    /// The part of the screen in which people see them.
    let visibleFrame: CGRect

    /// The way from the beginning of one item to that of the next.
    let step: CGFloat

    /// The direction in which people read.
    let direction: LayoutDirection

    /// Finds the item on which something stands.
    ///
    /// - Parameter element: Where it stands, such as the element with the focus.
    /// - Returns: The place of the item, or nothing if people do not see the middle of the element there.
    func item(around element: CGRect) -> Int? {
        let middle = CGPoint(x: element.midX, y: element.midY)
        guard frame.intersection(visibleFrame).contains(middle) else { return nil }
        let way = direction == .rightToLeft ? frame.maxX - middle.x : middle.x - frame.minX
        return Int(way / step)
    }
}
