import SwiftUI

/// How the design system sets a kind of text.
struct Typesetting {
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

    /// The room that a text needs between its lines beyond the one that the font brings.
    ///
    /// - Parameter size: The font size in points.
    /// - Returns: The room in points.
    func lineSpacing(at size: CGFloat) -> CGFloat {
        max(0, (lineHeight - Self.naturalLineHeight) * size)
    }
}
