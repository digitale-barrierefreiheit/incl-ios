import CoreGraphics

/// The room that a carousel has.
struct CarouselRoom: Equatable {
    /// The width of its place.
    let width: CGFloat

    /// The height of the window, in which a picture must not be too high.
    let windowHeight: CGFloat

    /// How large the person reads.
    let textScale: CGFloat

    /// The width and the height of an arrow, if nothing limits it.
    var arrowSide: CGFloat {
        max(DbfTokens.Sizes.targetIos, DbfTokens.Sizes.space12 * textScale)
    }

    /// Measures the arrows of a list.
    ///
    /// Below a narrow list, two arrows as large as the largest letters would stand on each other.
    ///
    /// - Parameter listWidth: The width of the list.
    /// - Returns: The width and the height of an arrow.
    func arrowSide(at listWidth: CGFloat) -> CGFloat {
        let gap = ArrowPlace.belowDots.gap(isForCards: false) * textScale
        return min(arrowSide, (listWidth - gap) / 2)
    }

    /// The width and the height of a dot, and the room between two of them.
    ///
    /// Whole points keep all dots equally large, because every one then begins at a pixel of the screen.
    var dotSide: CGFloat { (DotRows.side * textScale).rounded() }

    /// Finds out whether arrows have room on a list or beside it.
    ///
    /// - Parameter width: The width of the list or of the whole carousel.
    /// - Returns: Whether they would take a quarter of it at most.
    func holdsArrows(within width: CGFloat) -> Bool {
        width / textScale >= DbfTokens.Sizes.containerCarouselArrows
    }
}
