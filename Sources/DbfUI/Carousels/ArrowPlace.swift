import CoreGraphics

/// Where the arrows of a carousel stand.
enum ArrowPlace: CaseIterable {
    /// On the pictures, in the middle of their height.
    case onPictures

    /// On both sides of the list, where they hide nothing.
    case besideList

    /// Below the list, at both ends of the dots.
    case besideDots

    /// Below the dots, which need the whole width.
    case belowDots

    /// Measures the room between an arrow and what stands beside it: the edge of a picture, the list or the
    /// dots.
    ///
    /// - Parameter isForCards: Whether the list holds cards, whose shadows need a little more room.
    /// - Returns: The room at the default text size.
    func gap(isForCards: Bool) -> CGFloat {
        self == .besideList && isForCards ? DbfTokens.Sizes.space4 : DbfTokens.Sizes.space3
    }
}
