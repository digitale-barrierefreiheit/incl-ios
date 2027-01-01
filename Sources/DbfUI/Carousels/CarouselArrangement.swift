import CoreGraphics

/// How the parts of a carousel share the room that it has.
struct CarouselArrangement: Equatable {
    /// The width of the list.
    let listWidth: CGFloat

    /// How many items people see side by side as a whole.
    let itemsInView: Int

    /// The share of the list that these items take.
    ///
    /// In the rest, the beginning of the next one shows.
    let share: CGFloat

    /// The room between two items.
    let gap: CGFloat

    /// The width and the height of an arrow.
    let arrowSide: CGFloat

    /// Where the arrows stand, or nothing if the carousel has none.
    var arrows: ArrowPlace?

    /// The width of an item.
    var itemWidth: CGFloat {
        (share * listWidth + gap) / CGFloat(itemsInView) - gap
    }

    /// The room behind the last item, which can so stand in front like every other one.
    var roomBehindItems: CGFloat {
        (1 - share) * listWidth
    }
}
