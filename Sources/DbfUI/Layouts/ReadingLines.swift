import SwiftUI

/// Keeps the lines of a text short enough to read them easily, but takes no more room than its words need.
///
/// A control with a short text below it can so stand beside another one.
struct ReadingLines: Layout {
    /// The width of the longest line.
    let width: CGFloat

    /// Measures the text.
    ///
    /// - Parameters:
    ///   - proposal: The room for the text.
    ///   - subviews: The text.
    ///   - cache: Nothing.
    /// - Returns: The size of the text in lines that are easy to read.
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let lines = ProposedViewSize(width: min(proposal.width ?? width, width), height: proposal.height)
        return subviews.first?.sizeThatFits(lines) ?? .zero
    }

    /// Places the text.
    ///
    /// - Parameters:
    ///   - bounds: The place of the text.
    ///   - proposal: The room that the text was offered.
    ///   - subviews: The text.
    ///   - cache: Nothing.
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        subviews.first?.place(at: bounds.origin, proposal: ProposedViewSize(bounds.size))
    }
}
