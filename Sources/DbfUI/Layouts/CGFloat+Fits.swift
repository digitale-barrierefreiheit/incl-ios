import CoreGraphics

/// The room that a row has for its parts.
extension CGFloat {
    /// How much the sum of several widths may differ from the same sum in another order.
    ///
    /// It is far less than people see.
    private static let roundingError: CGFloat = 0.001

    /// Tells whether something this wide has room in a row.
    ///
    /// A row is often exactly as wide as its parts together. Added in another order, their widths make a sum
    /// that differs in its last digits. Without a tolerance, the last part would then move to the next row,
    /// although there is room for all.
    ///
    /// - Parameter room: The length of the row.
    /// - Returns: Whether all of it stands in the row.
    func fits(in room: CGFloat) -> Bool {
        self <= room + Self.roundingError
    }

    /// The whole points of a length, of which one that lacks only a rounding error counts as well.
    var wholePoints: CGFloat {
        (self + Self.roundingError).rounded(.down)
    }
}
