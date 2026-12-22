import SwiftUI

/// Sets segments side by side, all as high as the highest.
///
/// Neighbors share the line between them.
struct SegmentRow: Layout {
    /// Whether every segment is as wide as the widest.
    let isEqualWidth: Bool

    /// Measures the row.
    ///
    /// - Parameters:
    ///   - proposal: The room that the row may take. It takes as much as its words need.
    ///   - subviews: The segments.
    ///   - cache: Nothing.
    /// - Returns: The size of the row.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        size(ofRowWith: subviews.map { $0.sizeThatFits(.unspecified) })
    }

    /// Places the segments one after the other.
    ///
    /// - Parameters:
    ///   - bounds: The place of the row.
    ///   - proposal: The room that the row was offered.
    ///   - subviews: The segments.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let widths = widths(ofSegmentsWith: subviews.map { $0.sizeThatFits(.unspecified) })
        for (subview, (start, width)) in zip(subviews, zip(starts(ofSegmentsWith: widths), widths)) {
            subview.place(
                at: CGPoint(x: bounds.minX + start, y: bounds.minY),
                proposal: ProposedViewSize(width: width, height: bounds.height)
            )
        }
    }

    /// The size of a row.
    ///
    /// - Parameter sizes: How large each segment is by itself.
    /// - Returns: The size, in which every line between two segments counts once.
    func size(ofRowWith sizes: [CGSize]) -> CGSize {
        let widths = widths(ofSegmentsWith: sizes)
        let end = zip(starts(ofSegmentsWith: widths), widths).map(+).last ?? 0
        return CGSize(width: end, height: sizes.map(\.height).max() ?? 0)
    }

    /// The widths of the segments in the row.
    ///
    /// - Parameter sizes: How large each segment is by itself.
    /// - Returns: The width of each segment.
    private func widths(ofSegmentsWith sizes: [CGSize]) -> [CGFloat] {
        let widths = sizes.map(\.width)
        return isEqualWidth ? widths.map { _ in widths.max() ?? 0 } : widths
    }

    /// Where the segments start.
    ///
    /// Each lies over the line at the end of the one before.
    ///
    /// - Parameter widths: The width of each segment.
    /// - Returns: The distance of each segment from the start of the row.
    private func starts(ofSegmentsWith widths: [CGFloat]) -> [CGFloat] {
        widths.indices.map { widths.prefix($0).reduce(0) { $0 + $1 - ChoicePlace.divider } }
    }
}
