import SwiftUI

/// The places of the parts of a carousel.
extension CarouselPlan {
    /// Finds out where the list stands and where everything that leads on.
    ///
    /// - Parameter room: The room of the carousel.
    /// - Returns: The layout for the list, both arrows and the dots, or for the list and what is below it.
    func layout(in room: CarouselRoom) -> AnyLayout {
        let arrangement = arrangement(in: room)
        guard let arrows = arrangement.arrows else {
            let gap = DbfTokens.Sizes.space4 * room.textScale
            return AnyLayout(VStackLayout(alignment: .leading, spacing: gap))
        }
        return AnyLayout(
            ArrowsAndDots(
                arrows: arrows,
                side: arrangement.arrowSide,
                pictureHeight: format.map { arrangement.itemWidth / $0 },
                textScale: room.textScale
            )
        )
    }
}
