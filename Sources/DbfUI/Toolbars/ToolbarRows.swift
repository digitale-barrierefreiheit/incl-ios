import SwiftUI

/// Sets the groups of a toolbar or the buttons of a group side by side, in as few rows as they need.
struct ToolbarRows: Layout {
    /// The room between two parts side by side.
    ///
    /// Below zero, they lie over each other.
    let gap: CGFloat

    /// The room between two rows.
    let rowGap: CGFloat

    /// Whether the parts of a row share whatever room is left in it.
    var fillsRows = false

    /// Measures all rows.
    ///
    /// - Parameters:
    ///   - proposal: The room for the rows. Its width decides where one ends.
    ///   - subviews: The parts.
    ///   - cache: Nothing.
    /// - Returns: The size of all rows.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        frames(of: subviews, in: proposal).reduce(CGRect.zero) { $0.union($1) }.size
    }

    /// Places the parts row by row, each in the middle of the height.
    ///
    /// - Parameters:
    ///   - bounds: The place of the rows.
    ///   - proposal: The room for the rows.
    ///   - subviews: The parts.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (subview, frame) in zip(subviews, frames(of: subviews, in: proposal)) {
            subview.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.midY),
                anchor: .leading,
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// Finds the place of each part.
    ///
    /// - Parameters:
    ///   - widths: The width that each part needs by itself.
    ///   - rowWidth: The length of a row.
    ///   - height: Measures how high a part is in a width.
    /// - Returns: The frames in the same order, from the start of the first row.
    func frames(
        ofWidths widths: [CGFloat],
        within rowWidth: CGFloat,
        height: (_ part: Int, _ width: CGFloat) -> CGFloat
    ) -> [CGRect] {
        rows(ofWidths: widths.map { min($0, rowWidth) }, within: rowWidth).reduce(into: []) { frames, row in
            let top = frames.last.map { $0.maxY + rowGap } ?? 0
            let highest = row.enumerated().map { height(frames.count + $0, $1) }.max() ?? 0
            var start: CGFloat = 0
            for width in row {
                frames.append(CGRect(x: start, y: top, width: width, height: highest))
                start += width + gap
            }
        }
    }

    /// Finds the place of each view.
    ///
    /// - Parameters:
    ///   - subviews: The parts.
    ///   - proposal: The room for the rows.
    /// - Returns: The frames in the same order, from the start of the first row.
    private func frames(of subviews: Subviews, in proposal: ProposedViewSize) -> [CGRect] {
        let widths = subviews.map { $0.sizeThatFits(.unspecified).width }
        return frames(ofWidths: widths, within: proposal.width ?? .infinity) { part, width in
            subviews[part].sizeThatFits(ProposedViewSize(width: width, height: nil)).height
        }
    }

    /// Fills one row after the other.
    ///
    /// - Parameters:
    ///   - widths: The width that each part needs, none of which is longer than a row.
    ///   - rowWidth: The length of a row.
    /// - Returns: The widths that the parts get in each row.
    private func rows(ofWidths widths: [CGFloat], within rowWidth: CGFloat) -> [[CGFloat]] {
        var rows: [[CGFloat]] = []
        for width in widths {
            if let row = rows.last, length(of: row + [width]).fits(in: rowWidth) {
                rows[rows.count - 1].append(width)
            } else {
                rows.append([width])
            }
        }
        return fillsRows && rowWidth.isFinite ? rows.map { filled($0, to: rowWidth) } : rows
    }

    /// Shares what is left of a row equally among its parts.
    ///
    /// - Parameters:
    ///   - row: The width that each part needs.
    ///   - rowWidth: The length of a row.
    /// - Returns: The widths with which they fill the row.
    private func filled(_ row: [CGFloat], to rowWidth: CGFloat) -> [CGFloat] {
        let share = (rowWidth - length(of: row)) / CGFloat(row.count)
        return row.map { $0 + share }
    }

    /// Measures a row.
    ///
    /// - Parameter row: The widths of its parts.
    /// - Returns: The length of all parts with the room between them.
    private func length(of row: [CGFloat]) -> CGFloat {
        row.reduce(-gap) { $0 + gap + $1 }
    }
}
