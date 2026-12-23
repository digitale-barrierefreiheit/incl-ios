import SwiftUI

/// Gives a view a size in whole points.
///
/// SwiftUI rounds the size of a `geometryGroup()`. If that takes the smallest fraction of a point away from
/// the words in it, dots take the place of their last letters.
struct WholePoints: Layout {
    /// Finds the room for the view.
    ///
    /// - Parameter proposal: The room that is there.
    /// - Returns: The room in whole points, which is not larger.
    static func room(within proposal: ProposedViewSize) -> ProposedViewSize {
        ProposedViewSize(width: proposal.width?.rounded(.down), height: proposal.height?.rounded(.down))
    }

    /// Finds the size of the view.
    ///
    /// - Parameter size: What the view needs.
    /// - Returns: The size in whole points, which is not smaller.
    static func size(around size: CGSize) -> CGSize {
        CGSize(width: size.width.rounded(.up), height: size.height.rounded(.up))
    }

    /// Measures the view.
    ///
    /// - Parameters:
    ///   - proposal: The room for the view.
    ///   - subviews: The view.
    ///   - cache: Nothing.
    /// - Returns: The size of the view in whole points.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        Self.size(around: subviews.first?.sizeThatFits(Self.room(within: proposal)) ?? .zero)
    }

    /// Places the view, in the same room for which it was measured.
    ///
    /// In any other room, its words could need one more line, for which there would be no height.
    ///
    /// - Parameters:
    ///   - bounds: The place of the view.
    ///   - proposal: The room that is there.
    ///   - subviews: The view.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        subviews.first?.place(at: bounds.origin, proposal: Self.room(within: proposal))
    }
}
