import CoreGraphics

/// What an app wants to show in a carousel.
struct CarouselPlan: Equatable {
    /// The number of pictures or cards.
    var itemCount: Int

    /// The width of the pictures divided by their height, or nothing for cards.
    var format: CGFloat? = 16 / 9

    /// Whether both buttons show words.
    var showsWords = false

    /// Whether the arrows have to stand beside the pictures.
    ///
    /// Beside cards they always do.
    var areArrowsBeside = false
}

/// How a carousel uses its room.
extension CarouselPlan {
    /// Shares the room of a carousel among its parts.
    ///
    /// - Parameter room: The room.
    /// - Returns: How the parts share it.
    func arrangement(in room: CarouselRoom) -> CarouselArrangement {
        if itemCount <= itemsSideBySide(within: room.width, in: room) {
            return list(within: room.width, in: room)
        }
        if showsWords {
            return list(within: room.width, in: room, taking: DbfTokens.Layout.carouselShare)
        }
        if (areArrowsBeside || format == nil) && room.holdsArrows(within: room.width) {
            return listBetweenArrows(in: room)
        }
        var arrangement = list(within: room.width, in: room)
        arrangement.arrows = arrows(within: arrangement.listWidth, in: room)
        return arrangement
    }

    /// Arranges the list alone.
    ///
    /// Pictures that would be too high for the window make it narrower. Cards have no limit.
    ///
    /// - Parameters:
    ///   - width: The width that is left for the list.
    ///   - room: The room of the carousel.
    ///   - share: The share of the list that shows whole items.
    /// - Returns: The list without arrows.
    private func list(
        within width: CGFloat,
        in room: CarouselRoom,
        taking share: CGFloat = 1
    ) -> CarouselArrangement {
        let widest = format.map { room.windowHeight * DbfTokens.Layout.pictureHeightShare * $0 / share }
        let listWidth = min(width, widest ?? width)
        return CarouselArrangement(
            listWidth: listWidth,
            itemsInView: max(1, min(itemCount, itemsSideBySide(within: listWidth, in: room))),
            share: share,
            gap: format == nil
                ? DbfTokens.Sizes.space6 * room.textScale
                : DbfTokens.Layout.carouselGapShare * listWidth,
            arrowSide: room.arrowSide(at: listWidth)
        )
    }

    /// Takes the room for both arrows from the list.
    ///
    /// - Parameter room: The room of the carousel.
    /// - Returns: The list with an arrow on each side.
    private func listBetweenArrows(in room: CarouselRoom) -> CarouselArrangement {
        let gap = ArrowPlace.besideList.gap(isForCards: format == nil) * room.textScale
        var arrangement = list(within: room.width - 2 * (room.arrowSide + gap), in: room)
        arrangement.arrows = .besideList
        return arrangement
    }

    /// Finds the place of arrows that take no room from the list.
    ///
    /// On a small picture, they would hide more than a quarter of it.
    ///
    /// - Parameters:
    ///   - width: The width of the list.
    ///   - room: The room of the carousel.
    /// - Returns: The place of the arrows.
    private func arrows(within width: CGFloat, in room: CarouselRoom) -> ArrowPlace {
        guard !room.holdsArrows(within: width) else { return .onPictures }
        let gap = ArrowPlace.besideDots.gap(isForCards: format == nil) * room.textScale
        let dots = CGFloat(2 * itemCount - 1) * room.dotSide
        return (dots + 2 * (room.arrowSide + gap)).fits(in: width) ? .besideDots : .belowDots
    }

    /// Counts how many items stand side by side.
    ///
    /// - Parameters:
    ///   - width: The width of the list.
    ///   - room: The room of the carousel.
    /// - Returns: One picture, or up to three cards.
    private func itemsSideBySide(within width: CGFloat, in room: CarouselRoom) -> Int {
        guard format == nil else { return 1 }
        return switch width / room.textScale {
        case DbfTokens.Sizes.containerCardsThree...: 3
        case DbfTokens.Sizes.containerCardsTwo...: 2
        default: 1
        }
    }
}
