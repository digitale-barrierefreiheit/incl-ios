/// The colors of buttons.
extension DbfButtonVariant {
    /// The colors of a button that people can use.
    ///
    /// - Parameter isTouched: Whether a finger or a pointer is on the button.
    /// - Returns: The colors.
    func palette(isTouched: Bool) -> ControlPalette {
        let words = isTouched ? DbfColorRole.linkHover : .link
        return switch self {
        case .primary:
            ControlPalette(words: .onAction, fill: Paint(isTouched ? .actionHover : .action))
        case .secondary:
            ControlPalette(
                words: words,
                fill: isTouched ? Paint(words, opacity: DbfTokens.Tint.hover) : .clear,
                frame: Paint(isTouched ? words : .borderControl)
            )
        case .quiet:
            ControlPalette(words: words)
        }
    }

    /// The gray colors of a button that people cannot use.
    var unavailablePalette: ControlPalette {
        switch self {
        case .primary: ControlPalette(words: .textMuted, fill: Paint(.surfaceDisabled), frame: Paint(.border))
        case .secondary: ControlPalette(words: .textMuted, frame: Paint(.border))
        case .quiet: ControlPalette(words: .textMuted)
        }
    }
}
