import SwiftUI

/// Places the list of a carousel, both arrows and the dots.
///
/// Buttons and dots stay at the same place, whatever the list shows. People can so press several times
/// without looking for the button.
struct ArrowsAndDots: Layout {
    /// Where the arrows stand.
    let arrows: ArrowPlace

    /// The width and the height of an arrow.
    let side: CGFloat

    /// The height of a picture without its caption, or nothing for cards, which are as high as the list.
    let pictureHeight: CGFloat?

    /// How large the person reads.
    let textScale: CGFloat

    /// The room between an arrow and what stands beside it.
    private var arrowGap: CGFloat { arrows.gap(isForCards: pictureHeight == nil) * textScale }

    /// The room below the list.
    private var gapBelowList: CGFloat { DbfTokens.Sizes.space4 * textScale }

    /// Measures all parts.
    ///
    /// - Parameters:
    ///   - proposal: The room for the carousel, which its list has already taken into account.
    ///   - subviews: The list, both arrows and the dots.
    ///   - cache: Nothing.
    /// - Returns: The size of the carousel.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        frames(of: subviews).reduce(CGRect.zero) { $0.union($1) }.size
    }

    /// Places all parts.
    ///
    /// - Parameters:
    ///   - bounds: The place of the carousel.
    ///   - proposal: The room for the carousel.
    ///   - subviews: The list, both arrows and the dots.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (subview, frame) in zip(subviews, frames(of: subviews)) {
            subview.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// Finds the place of each part.
    ///
    /// - Parameters:
    ///   - list: The size of the list.
    ///   - dots: The size of all dots.
    /// - Returns: The frames of the list, of the arrow back, of the arrow on and of the dots.
    func frames(list: CGSize, dots: CGSize) -> [CGRect] {
        let besideList = arrows == .besideList ? side + arrowGap : 0
        let width = list.width + 2 * besideList
        let inset = arrows == .onPictures ? arrowGap : 0
        let tops = tops(below: list.height, around: dots.height)
        let arrow = CGSize(width: side, height: side)
        return [
            CGRect(origin: CGPoint(x: besideList, y: 0), size: list),
            CGRect(origin: CGPoint(x: inset, y: tops.arrows), size: arrow),
            CGRect(origin: CGPoint(x: width - inset - side, y: tops.arrows), size: arrow),
            CGRect(origin: CGPoint(x: (width - dots.width) / 2, y: tops.dots), size: dots),
        ]
    }

    /// Finds the place of each view.
    ///
    /// - Parameter subviews: The list, both arrows and the dots.
    /// - Returns: The frames in the same order.
    private func frames(of subviews: Subviews) -> [CGRect] {
        guard let list = subviews.first?.sizeThatFits(.unspecified), let dots = subviews.last
        else { return [] }
        let besideDots = arrows == .besideDots ? 2 * (side + arrowGap) : 0
        let line = ProposedViewSize(width: list.width - besideDots, height: nil)
        return frames(list: list, dots: dots.sizeThatFits(line))
    }

    /// Finds the upper edges of the arrows and of the dots.
    ///
    /// - Parameters:
    ///   - list: The height of the list with its captions.
    ///   - dots: The height of all dots.
    /// - Returns: Both edges, from the upper edge of the list.
    private func tops(below list: CGFloat, around dots: CGFloat) -> (arrows: CGFloat, dots: CGFloat) {
        let belowList = list + gapBelowList
        return switch arrows {
        case .onPictures, .besideList: (((pictureHeight ?? list) - side) / 2, belowList)
        case .besideDots: (belowList, belowList + (side - dots) / 2)
        case .belowDots: (belowList + dots + gapBelowList, belowList)
        }
    }
}
