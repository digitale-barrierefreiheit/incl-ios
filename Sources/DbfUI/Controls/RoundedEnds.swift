import SwiftUI

/// A rectangle with one or more rounded ends, like the stripes of the logo.
///
/// The shape follows the reading direction: its trailing end lies on the left in Arabic or Hebrew.
nonisolated struct RoundedEnds: InsettableShape {
    /// The sides whose two corners are rounded.
    private let ends: Edge.Set

    /// How round the corners are at most.
    private let radius: CGFloat

    /// How far the shape stays away from its bounds.
    private let inset: CGFloat

    /// The ends change sides with the reading direction.
    ///
    /// The app around the library decides this for shapes that do not say it by themselves.
    var layoutDirectionBehavior: LayoutDirectionBehavior { .mirrors }

    /// Creates a shape that fills its bounds.
    ///
    /// - Parameters:
    ///   - ends: The sides whose two corners are rounded.
    ///   - radius: How round the corners are at most. A lower shape has half circles at its ends.
    init(_ ends: Edge.Set, radius: CGFloat = DbfTokens.Sizes.radiusButtonEnd) {
        self.init(ends, radius: radius, inset: 0)
    }

    /// Creates a shape.
    ///
    /// - Parameters:
    ///   - ends: The sides whose two corners are rounded.
    ///   - radius: How round the corners are at most.
    ///   - inset: How far the shape stays away from its bounds.
    private init(_ ends: Edge.Set, radius: CGFloat, inset: CGFloat) {
        self.ends = ends
        self.radius = radius
        self.inset = inset
    }

    /// Draws the shape.
    ///
    /// - Parameter rect: The bounds of the shape.
    /// - Returns: The outline.
    func path(in rect: CGRect) -> Path {
        let seenRadius = max(0, min(radius, rect.height / 2) - inset)
        return UnevenRoundedRectangle(cornerRadii: cornerRadii(seenRadius), style: .circular)
            .path(in: rect.insetBy(dx: inset, dy: inset))
    }

    /// Makes the shape smaller on every side.
    ///
    /// - Parameter amount: How far each side moves inward.
    /// - Returns: The smaller shape.
    func inset(by amount: CGFloat) -> RoundedEnds {
        RoundedEnds(ends, radius: radius, inset: inset + amount)
    }

    /// Rounds the corners at the ends and leaves the others sharp.
    ///
    /// - Parameter radius: The radius of a rounded corner.
    /// - Returns: The radius of each corner.
    private func cornerRadii(_ radius: CGFloat) -> RectangleCornerRadii {
        RectangleCornerRadii(
            topLeading: ends.isDisjoint(with: [.top, .leading]) ? 0 : radius,
            bottomLeading: ends.isDisjoint(with: [.bottom, .leading]) ? 0 : radius,
            bottomTrailing: ends.isDisjoint(with: [.bottom, .trailing]) ? 0 : radius,
            topTrailing: ends.isDisjoint(with: [.top, .trailing]) ? 0 : radius
        )
    }
}
