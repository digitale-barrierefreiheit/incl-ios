import SwiftUI

/// Inter in a text style, as this person sees it: with their text size, their wish for bold text and their
/// window.
///
/// Texts that change their style in the middle of a line ask for a font this way.
@propertyWrapper
package struct StyledFont: DynamicProperty {
    /// How the design system sets the text.
    let typesetting: Typesetting

    /// The font size in narrow windows, grown with the text size that people have chosen.
    @ScaledMetric private var narrowSize: CGFloat

    /// The font size in wide windows, grown with the text size that people have chosen.
    @ScaledMetric private var wideSize: CGFloat

    /// Whether the window is narrow or wide.
    @Environment(\.horizontalSizeClass) private var windowWidth

    /// Whether people have turned on bold text.
    @Environment(\.legibilityWeight) private var legibilityWeight

    /// Prepares the font of a text style.
    ///
    /// - Parameters:
    ///   - style: The text style.
    ///   - isBold: Whether the letters are as strong as those of a label, whatever the style.
    package init(_ style: DbfTextStyle, isBold: Bool = false) {
        self.init(isBold ? style.typesetting.emphasized : style.typesetting)
    }

    /// Prepares the font of a text that no public text style describes.
    ///
    /// - Parameter typesetting: How the design system sets the text.
    package init(_ typesetting: Typesetting) {
        self.typesetting = typesetting
        _narrowSize = ScaledMetric(wrappedValue: typesetting.narrowSize, relativeTo: typesetting.reference)
        _wideSize = ScaledMetric(wrappedValue: typesetting.wideSize, relativeTo: typesetting.reference)
    }

    /// The font.
    package var wrappedValue: Font {
        InterFont(size: size, weight: weight).font
    }

    /// The height of a text with several lines in this font.
    ///
    /// - Parameter lines: How many lines the text has.
    /// - Returns: The height in points, with the room between the lines.
    package func height(ofLines lines: Int) -> CGFloat {
        typesetting.height(ofLines: lines, at: size)
    }

    /// The font size in this window.
    package var size: CGFloat {
        windowWidth == .regular
            ? typesetting.sizeInWideWindow(narrowSize: narrowSize, wideSize: wideSize)
            : narrowSize
    }

    /// How strong the letters are for this person.
    private var weight: InterWeight {
        legibilityWeight == .bold ? typesetting.weight.stronger : typesetting.weight
    }
}
