import SwiftUI

/// Sets the dots of a carousel side by side, in the middle of as many lines as they need.
struct DotRows: Layout {
    /// The width and the height of a dot, and the room between two of them, at the default text size.
    static let side = DbfTokens.Sizes.space3

    /// The room between two dots.
    let gap: CGFloat

    /// Measures the lines.
    ///
    /// - Parameters:
    ///   - proposal: The room for the dots. Its width decides where a line ends.
    ///   - subviews: The dots, all of the same size.
    ///   - cache: Nothing.
    /// - Returns: The size of all lines.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        frames(of: subviews, within: proposal.width ?? .infinity).reduce(CGRect.zero) { $0.union($1) }.size
    }

    /// Places the dots line by line.
    ///
    /// - Parameters:
    ///   - bounds: The place of all dots.
    ///   - proposal: The room for the dots.
    ///   - subviews: The dots.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (dot, frame) in zip(subviews, frames(of: subviews, within: bounds.width)) {
            dot.place(
                at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                proposal: ProposedViewSize(frame.size)
            )
        }
    }

    /// Finds the place of each dot.
    ///
    /// - Parameters:
    ///   - count: The number of dots.
    ///   - side: The width and the height of a dot.
    ///   - width: The length of a line.
    /// - Returns: Where the dots begin, from the start of the first line.
    func places(of count: Int, sized side: CGFloat, within width: CGFloat) -> [CGPoint] {
        let step = side + gap
        let inLine = (1...max(1, count)).last { (CGFloat($0) * step - gap).fits(in: width) } ?? 1
        return (0..<count).map { dot in
            let line = dot / inLine
            let missing = max(0, (line + 1) * inLine - count)
            let start = CGFloat(missing) * step / 2
            return CGPoint(x: start + CGFloat(dot % inLine) * step, y: CGFloat(line) * step)
        }
    }

    /// Finds the frame of each dot.
    ///
    /// - Parameters:
    ///   - dots: The dots.
    ///   - width: The length of a line.
    /// - Returns: The frames in the same order.
    private func frames(of dots: Subviews, within width: CGFloat) -> [CGRect] {
        let size = dots.first?.sizeThatFits(.unspecified) ?? .zero
        return places(of: dots.count, sized: size.width, within: width).map { CGRect(origin: $0, size: size) }
    }
}
