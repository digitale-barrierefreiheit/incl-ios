import SwiftUI

/// Sets two blocks side by side in the proportion 2 : 3, or one below the other where there is little room.
struct SplitColumns: Layout {
    /// The narrowest room for two columns, at the default text size.
    ///
    /// This is what the margins of a page leave of a window that is 768 points wide.
    private static let narrowestRoom = 768 - 2 * DbfTokens.Sizes.layoutGutter

    /// The first column as a share of both.
    private static let firstShare: CGFloat = 2 / 5

    /// How large the person reads.
    let textScale: CGFloat

    /// Measures both blocks.
    ///
    /// - Parameters:
    ///   - proposal: The room for the blocks. Its width decides whether they stand side by side.
    ///   - subviews: The two blocks.
    ///   - cache: Nothing.
    /// - Returns: The size of both.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        frames(of: subviews, within: proposal).reduce(CGRect.zero) { $0.union($1) }.size
    }

    /// Places both blocks.
    ///
    /// - Parameters:
    ///   - bounds: The place of the blocks.
    ///   - proposal: The room for the blocks.
    ///   - subviews: The two blocks.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (subview, frame) in zip(subviews, frames(of: subviews, within: proposal)) {
            subview.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// The width of each block.
    ///
    /// - Parameter width: The room for both.
    /// - Returns: Two widths in the proportion 2 : 3, or twice the whole width.
    func widths(within width: CGFloat) -> [CGFloat] {
        guard isSplit(within: width) else { return [width, width] }
        let columns = width - gap(within: width)
        return [columns * Self.firstShare, columns * (1 - Self.firstShare)]
    }

    /// The place of each block.
    ///
    /// - Parameters:
    ///   - sizes: The size of each block in its width.
    ///   - width: The room for both.
    /// - Returns: The frames, side by side or one below the other.
    func frames(of sizes: [CGSize], within width: CGFloat) -> [CGRect] {
        let gap = gap(within: width)
        let first = CGRect(origin: .zero, size: sizes[0])
        let second =
            isSplit(within: width)
            ? CGPoint(x: width * Self.firstShare + gap * (1 - Self.firstShare), y: 0)
            : CGPoint(x: 0, y: first.maxY + gap)
        return [first, CGRect(origin: second, size: sizes[1])]
    }

    /// Measures the blocks and finds their places.
    ///
    /// - Parameters:
    ///   - subviews: The two blocks.
    ///   - proposal: The room for the blocks.
    /// - Returns: The frames.
    private func frames(of subviews: Subviews, within proposal: ProposedViewSize) -> [CGRect] {
        let width = proposal.replacingUnspecifiedDimensions().width
        let sizes = zip(subviews, widths(within: width)).map { subview, width in
            CGSize(
                width: width,
                height: subview.sizeThatFits(ProposedViewSize(width: width, height: nil)).height
            )
        }
        return frames(of: sizes, within: width)
    }

    /// Whether the blocks stand side by side.
    ///
    /// - Parameter width: The room for both.
    /// - Returns: Whether it is enough for two columns.
    private func isSplit(within width: CGFloat) -> Bool {
        width / textScale >= Self.narrowestRoom
    }

    /// The room between the blocks.
    ///
    /// - Parameter width: The room for both.
    /// - Returns: More room between two columns than between two blocks below each other.
    private func gap(within width: CGFloat) -> CGFloat {
        textScale * (isSplit(within: width) ? DbfTokens.Sizes.space16 : DbfTokens.Sizes.space8)
    }
}
