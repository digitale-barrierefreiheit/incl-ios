import SwiftUI

/// How the design system sets a kind of text.
package struct Typesetting {
    /// The distance from line to line that Inter brings by itself, as a multiple of the font size.
    private static let naturalLineHeight: CGFloat = 1.21

    /// The font size in narrow windows, such as on a phone, at the default text size.
    let narrowSize: CGFloat

    /// The font size in wide windows, such as on a tablet, at the default text size.
    let wideSize: CGFloat

    /// How strong the letters are.
    var weight = InterWeight.regular

    /// The distance from line to line, as a multiple of the font size.
    var lineHeight = DbfTokens.LineHeights.body

    /// The room between letters, as a share of the font size.
    var tracking: CGFloat = 0

    /// The text style of the system with which the text grows when people choose a larger text size.
    var reference = Font.TextStyle.body

    /// Whether the text stands in capital letters.
    var isUppercase = false

    /// The large number of a goal, which counts more than everything around it.
    package static var figure: Typesetting {
        Typesetting(
            narrowSize: DbfTokens.Sizes.textSizeMinFigure,
            wideSize: DbfTokens.Sizes.textSizeFigure,
            weight: .bold,
            lineHeight: 1,
            tracking: DbfTokens.Tracking.display,
            reference: .largeTitle
        )
    }

    /// The same text in letters as strong as those of a label.
    var emphasized: Typesetting {
        var strong = self
        strong.weight = .semibold
        return strong
    }

    /// Chooses the font size in a wide window for people who have chosen another text size.
    ///
    /// Headings are larger there than in a narrow window. With larger text, they only grow as soon as the
    /// ones in narrow windows have caught up, so that long words still fit into a line.
    ///
    /// - Parameters:
    ///   - narrowSize: The font size in narrow windows, grown with the text size.
    ///   - wideSize: The font size in wide windows, grown in the same way.
    /// - Returns: The font size in points.
    func sizeInWideWindow(narrowSize: CGFloat, wideSize: CGFloat) -> CGFloat {
        max(narrowSize, min(wideSize, self.wideSize))
    }

    /// The room that a text needs between its lines beyond the one that the font brings.
    ///
    /// - Parameter size: The font size in points.
    /// - Returns: The room in points.
    func lineSpacing(at size: CGFloat) -> CGFloat {
        max(0, (lineHeight - Self.naturalLineHeight) * size)
    }

    /// The height of a text with several lines.
    ///
    /// - Parameters:
    ///   - lines: How many lines the text has.
    ///   - size: The font size in points.
    /// - Returns: The height in points, with the room between the lines.
    func height(ofLines lines: Int, at size: CGFloat) -> CGFloat {
        CGFloat(lines) * Self.naturalLineHeight * size + CGFloat(lines - 1) * lineSpacing(at: size)
    }
}
