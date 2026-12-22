import SwiftUI

/// Sets controls side by side, like the words of a text: what does not fit moves to the next line.
struct WrappingRow: Layout {
    /// The room between two controls and between two lines.
    let gap: CGFloat

    /// Measures the lines.
    ///
    /// - Parameters:
    ///   - proposal: The room for the controls. Its width decides where a line ends.
    ///   - subviews: The controls.
    ///   - cache: Nothing.
    /// - Returns: The size of all lines.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let frames = frames(of: sizes(of: subviews, in: proposal), within: proposal.width ?? .infinity)
        return frames.reduce(CGRect.zero) { $0.union($1) }.size
    }

    /// Places the controls line by line.
    ///
    /// - Parameters:
    ///   - bounds: The place of the lines.
    ///   - proposal: The room for the controls.
    ///   - subviews: The controls.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let frames = frames(of: sizes(of: subviews, in: proposal), within: proposal.width ?? .infinity)
        for (subview, frame) in zip(subviews, frames) {
            subview.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// Finds the place of each control.
    ///
    /// - Parameters:
    ///   - sizes: The size of each control.
    ///   - width: The length of a line.
    /// - Returns: The frames, from the start of the first line.
    func frames(of sizes: [CGSize], within width: CGFloat) -> [CGRect] {
        var frames: [CGRect] = []
        for size in sizes {
            frames.append(CGRect(origin: origin(of: size, after: frames, within: width), size: size))
        }
        return frames
    }

    /// Finds the place of the next control.
    ///
    /// - Parameters:
    ///   - size: The size of the control.
    ///   - frames: The controls that already have a place.
    ///   - width: The length of a line.
    /// - Returns: The place behind the last control, or at the start of the next line.
    private func origin(of size: CGSize, after frames: [CGRect], within width: CGFloat) -> CGPoint {
        guard let last = frames.last else { return .zero }
        let behindLast = CGPoint(x: last.maxX + gap, y: last.minY)
        let nextLine = CGPoint(x: 0, y: (frames.map(\.maxY).max() ?? 0) + gap)
        return behindLast.x + size.width <= width ? behindLast : nextLine
    }

    /// Measures each control, none of which is longer than a line.
    ///
    /// - Parameters:
    ///   - subviews: The controls.
    ///   - proposal: The room for the controls.
    /// - Returns: The size of each control.
    private func sizes(of subviews: Subviews, in proposal: ProposedViewSize) -> [CGSize] {
        subviews.map { $0.sizeThatFits(ProposedViewSize(width: proposal.width, height: nil)) }
    }
}
