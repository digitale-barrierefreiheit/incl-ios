/// The colors of buttons.
extension DbfButtonVariant {
    /// The colors of a button that people can use.
    ///
    /// With more contrast, the frame at rest is close to the color of links. So it does not only take this
    /// color below a pointer, but also doubles.
    ///
    /// - Parameters:
    ///   - isTouched: Whether a finger or a pointer is on the button.
    ///   - hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: The colors.
    func palette(isTouched: Bool, hasMoreContrast: Bool) -> ControlPalette {
        let words = isTouched ? DbfColorRole.linkHover : .link
        return switch self {
        case .primary:
            ControlPalette(words: .onAction, fill: Paint(isTouched ? .actionHover : .action))
        case .secondary:
            ControlPalette(
                words: words,
                fill: isTouched ? Paint(words, opacity: DbfTokens.Tint.hover) : .clear,
                frame: Paint(isTouched ? words : .borderControl),
                frameWidth: (isTouched && hasMoreContrast ? 2 : 1) * DbfTokens.Sizes.borderControl
            )
        case .quiet:
            ControlPalette(words: words)
        }
    }

    /// The gray colors of a button that people cannot use.
    var unavailablePalette: ControlPalette {
        switch self {
        case .primary:
            ControlPalette(words: .textDisabled, fill: Paint(.surfaceDisabled), frame: Paint(.borderDisabled))
        case .secondary:
            ControlPalette(words: .textDisabled, frame: Paint(.borderDisabled))
        case .quiet:
            ControlPalette(words: .textDisabled)
        }
    }
}
