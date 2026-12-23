import SwiftUI

/// Keeps every line and every hyphen of a heading where people can see it.
///
/// SwiftUI sets a text once more when it draws it, in exactly the width that the text has claimed. A text
/// with hyphens claims too little, so that other lines come out and the last one gets lost. Besides, the
/// system lets a hyphen stick out of its line rather than break a word at a bad place, but cuts off what
/// sticks out.
struct HyphenRoom: TextRenderer {
    /// Finds how wide the letters of a line may still be if its hyphen sticks out.
    ///
    /// - Parameters:
    ///   - overhang: How far the hyphen sticks out.
    ///   - width: The room for the line.
    /// - Returns: The part of their width that the letters keep.
    static func horizontalScale(for overhang: CGFloat, within width: CGFloat) -> CGFloat {
        width / (width + overhang)
    }

    /// Finds the size of the words.
    ///
    /// Words with several lines claim all of the room in which they have been measured, in whole points, so
    /// that no screen rounds it.
    ///
    /// - Parameters:
    ///   - proposal: The room for the words.
    ///   - text: The words.
    /// - Returns: The size of the words.
    func sizeThatFits(proposal: ProposedViewSize, text: TextProxy) -> CGSize {
        let line = text.sizeThatFits(.unspecified)
        guard let width = proposal.width, line.width > width else { return line }
        let room = width.rounded(.down)
        let height = text.sizeThatFits(ProposedViewSize(width: room, height: proposal.height)).height
        return CGSize(width: room, height: height)
    }

    /// Draws the words if they need a hyphen.
    ///
    /// Otherwise, ``HeadingWords`` shows them in its own way.
    ///
    /// - Parameters:
    ///   - layout: The lines.
    ///   - context: Where they appear.
    func draw(layout: Text.Layout, in context: inout GraphicsContext) {
        guard !layout.breaksOnlyBetweenWords else { return }
        for line in layout { draw(line, in: context) }
    }

    /// Draws a line, with narrower letters if its hyphen would stick out.
    ///
    /// The letters keep their distances this way. If they only stood closer together, some would touch. Such
    /// a line fills its whole room, so it begins where the room does. In an app that people read from right
    /// to left, the system lets the first letters stick out instead of the hyphen.
    ///
    /// - Parameters:
    ///   - line: The line.
    ///   - context: Where it appears.
    private func draw(_ line: Text.Layout.Line, in context: GraphicsContext) {
        let overhang = overhangOfHyphen(in: line)
        guard overhang > 0 else { return context.draw(line) }
        let bounds = line.typographicBounds.rect
        var context = context
        context.scaleBy(x: Self.horizontalScale(for: overhang, within: bounds.width), y: 1)
        context.translateBy(x: -bounds.minX, y: 0)
        context.draw(line)
    }

    /// Finds how far the hyphen that the system has set at the end of a line sticks out.
    ///
    /// A space at the end may stick out as well, but nobody sees it.
    ///
    /// - Parameter line: The line.
    /// - Returns: The distance, which is not above zero if everything fits.
    private func overhangOfHyphen(in line: Text.Layout.Line) -> CGFloat {
        guard let hyphen = line.hyphen else { return 0 }
        return hyphen.typographicBounds.rect.maxX - line.typographicBounds.rect.maxX
    }
}
