import SwiftUI

/// Sets the texts of a view as the design system wants it.
struct TextStyleModifier: ViewModifier {
    /// The font of the texts.
    @StyledFont private var font: Font

    /// Prepares the settings of a text style.
    ///
    /// - Parameter style: The text style.
    init(_ style: DbfTextStyle) {
        _font = StyledFont(style)
    }

    /// Applies the settings.
    ///
    /// - Parameter content: The view with the texts.
    /// - Returns: The view with its texts set.
    func body(content: Content) -> some View {
        content
            .font(font)
            .tracking(typesetting.tracking * _font.size)
            .lineSpacing(typesetting.lineSpacing(at: _font.size))
            .textCase(typesetting.isUppercase ? .uppercase : nil)
    }

    /// How the design system sets the texts.
    private var typesetting: Typesetting {
        _font.typesetting
    }
}

/// Texts in the typeface of the design system.
extension View {
    /// Sets the texts of a view in Inter as the design system wants it, growing with the text size of the
    /// device.
    ///
    /// - Parameter style: The kind of text.
    /// - Returns: The view with its texts set.
    public func dbfTextStyle(_ style: DbfTextStyle) -> some View {
        modifier(TextStyleModifier(style))
    }
}
