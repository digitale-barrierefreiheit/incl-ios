import SwiftUI

/// Sets controls side by side, like the words of a text: what does not fit moves to the next line.
///
/// Their hints stand below all of them, because between two controls nobody would see to which of them a hint
/// belongs. Only if every control has a line of its own, each hint stands directly below its control.
struct WrappingRow: Layout {
    /// What stands in the row.
    struct Part {
        /// The size in a line of its own, which some controls fill.
        let size: CGSize

        /// The width that keeps all words in one line.
        let idealWidth: CGFloat

        /// Whether the part helps with the controls and is none itself.
        var isHint = false

        /// Whether the part takes a whole line, although its words need less.
        var fillsLine: Bool { !size.width.fits(in: idealWidth) }

        /// The size beside others, to which the part leaves as much room as it can.
        var sizeBesideOthers: CGSize {
            CGSize(width: min(size.width, idealWidth), height: size.height)
        }
    }

    /// How large the person reads.
    let textScale: CGFloat

    /// Whether every control gets a line of its own as soon as one does not fit.
    var wrapsAllAtOnce = false

    /// The room between two controls and between two lines.
    private var gap: CGFloat { DbfTokens.Sizes.space4 * textScale }

    /// The room above a hint.
    private var hintGap: CGFloat { DbfTokens.Sizes.space2 * textScale }

    /// Measures the lines.
    ///
    /// - Parameters:
    ///   - proposal: The room for the row. Its width decides where a line ends.
    ///   - subviews: The controls and their hints.
    ///   - cache: Nothing.
    /// - Returns: The size of all lines.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        frames(of: subviews, in: proposal).reduce(CGRect.zero) { $0.union($1) }.size
    }

    /// Places the controls line by line, and the hints below them.
    ///
    /// - Parameters:
    ///   - bounds: The place of the row.
    ///   - proposal: The room for the row.
    ///   - subviews: The controls and their hints.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (subview, frame) in zip(subviews, frames(of: subviews, in: proposal)) {
            subview.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// Finds the place of each part.
    ///
    /// - Parameters:
    ///   - parts: The controls, each followed by its hint, and at last what several of them share.
    ///   - width: The length of a line.
    /// - Returns: The frames in the same order, from the start of the first line.
    func frames(of parts: [Part], within width: CGFloat) -> [CGRect] {
        let isColumn = isColumn(of: parts.filter { !$0.isHint }, within: width)
        let hintsBelowRow = isColumn ? [] : parts.indices.filter { parts[$0].isHint }
        var frames = parts.map { CGRect(origin: .zero, size: isColumn ? $0.size : $0.sizeBesideOthers) }
        var placed: [CGRect] = []
        for index in parts.indices.filter({ !hintsBelowRow.contains($0) }) + hintsBelowRow {
            frames[index].origin = origin(of: parts[index], after: placed, within: isColumn ? 0 : width)
            placed.append(frames[index])
        }
        return frames
    }

    /// Finds the place of each view.
    ///
    /// - Parameters:
    ///   - subviews: The controls and their hints, none of which is longer than a line.
    ///   - proposal: The room for the row.
    /// - Returns: The frames in the same order, from the start of the first line.
    private func frames(of subviews: Subviews, in proposal: ProposedViewSize) -> [CGRect] {
        let line = ProposedViewSize(width: proposal.width, height: nil)
        let parts = subviews.map {
            Part(
                size: $0.sizeThatFits(line),
                idealWidth: $0.sizeThatFits(.unspecified).width,
                isHint: $0[IsHint.self]
            )
        }
        return frames(of: parts, within: proposal.width ?? .infinity)
    }

    /// Whether every control has a line of its own.
    ///
    /// None stands beside others if words would break there. Where a line hardly has room for a word, those
    /// that fill it stand alone as well.
    ///
    /// - Parameters:
    ///   - controls: The controls.
    ///   - width: The length of a line.
    /// - Returns: `true` if no control stands beside another one.
    private func isColumn(of controls: [Part], within width: CGFloat) -> Bool {
        let widths = controls.map(\.idealWidth)
        let neighbors = zip(widths, widths.dropFirst()).map { $0 + gap + $1 }
        let wholeLine = widths.reduce(-gap) { $0 + gap + $1 }
        let breaksWords = !(wrapsAllAtOnce ? [wholeLine] : neighbors).contains { $0.fits(in: width) }
        let isNarrow = width < DbfTokens.Sizes.containerNarrowest * textScale
        return breaksWords || (isNarrow && controls.allSatisfy(\.fillsLine))
    }

    /// Finds the place of the next part.
    ///
    /// - Parameters:
    ///   - part: The part.
    ///   - placed: The parts that already have a place.
    ///   - width: The length of a line.
    /// - Returns: The place behind the last control, or at the start of the next line.
    private func origin(of part: Part, after placed: [CGRect], within width: CGFloat) -> CGPoint {
        guard let last = placed.last else { return .zero }
        let behindLast = CGPoint(x: last.maxX + gap, y: last.minY)
        let nextLine = (placed.map(\.maxY).max() ?? 0) + (part.isHint ? hintGap : gap)
        let end = behindLast.x + part.sizeBesideOthers.width
        let fitsBehindLast = !part.isHint && end.fits(in: width)
        return fitsBehindLast ? behindLast : CGPoint(x: 0, y: nextLine)
    }
}
