import SwiftUI

/// The part of a bar that is done.
///
/// It begins flat where lines begin, and ends round, like the stripes of the logo.
nonisolated struct BarFill: Shape {
    /// How much is done, from 0 to 1.
    let share: Double

    /// The fill begins on the other side where people read from right to left.
    var layoutDirectionBehavior: LayoutDirectionBehavior { .mirrors }

    /// Draws the fill.
    ///
    /// - Parameter rect: The room for everything.
    /// - Returns: The outline, whose end is less round as long as hardly anything is done.
    func path(in rect: CGRect) -> Path {
        let width = rect.width * share
        return RoundedEnds(.trailing, radius: min(DbfTokens.Sizes.radiusStripe, width))
            .path(in: CGRect(x: rect.minX, y: rect.minY, width: width, height: rect.height))
    }
}
