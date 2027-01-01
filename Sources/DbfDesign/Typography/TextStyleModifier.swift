import SwiftUI

/// Sets the texts of a view as the design system wants it.
struct TextStyleModifier: ViewModifier {
    /// The font of the texts.
    @StyledFont private var font: Font

    /// Prepares the settings.
    ///
    /// - Parameter typesetting: How the design system sets the texts.
    init(_ typesetting: Typesetting) {
        _font = StyledFont(typesetting)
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
        typeset(as: style.typesetting)
    }

    /// Sets the texts of a view in a way that no public text style describes.
    ///
    /// - Parameter typesetting: How the design system sets the texts.
    /// - Returns: The view with its texts set.
    package func typeset(as typesetting: Typesetting) -> some View {
        modifier(TextStyleModifier(typesetting))
    }
}
