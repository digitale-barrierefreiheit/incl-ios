import SwiftUI

/// Sets a mark at the end of a row of words, or below them where a long word needs the whole line.
struct MarkAtEnd: Layout {
    /// The room between the words and the mark.
    let gap: CGFloat

    /// Whether large text fills a line with a few letters.
    let isRoomScarce: Bool

    /// Measures the row, which is as wide as its place.
    ///
    /// - Parameters:
    ///   - proposal: The room for the row.
    ///   - subviews: The words and the mark.
    ///   - cache: Nothing.
    /// - Returns: The size of the row.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let widths = subviews.map { $0.sizeThatFits(.unspecified).width }
        let width = proposal.width ?? widths.reduce(gap, +)
        return CGSize(width: width, height: row(of: subviews, within: width)?.height ?? 0)
    }

    /// Places the words and the mark.
    ///
    /// - Parameters:
    ///   - bounds: The place of the row.
    ///   - proposal: The room for the row.
    ///   - subviews: The words and the mark.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard let row = row(of: subviews, within: bounds.width) else { return }
        for (subview, frame) in zip(subviews, [row.words, row.mark]) {
            subview.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// Finds the place of both.
    ///
    /// - Parameters:
    ///   - subviews: The words and the mark.
    ///   - width: How wide the row is.
    /// - Returns: The row, or nothing if there are no words.
    private func row(of subviews: Subviews, within width: CGFloat) -> MarkedRow? {
        guard let words = subviews.first, let mark = subviews.last else { return nil }
        return MarkedRow(
            width: width,
            mark: mark.sizeThatFits(.unspecified),
            gap: gap,
            isRoomScarce: isRoomScarce
        ) { width in
            words.sizeThatFits(ProposedViewSize(width: width, height: nil)).height
        }
    }
}
