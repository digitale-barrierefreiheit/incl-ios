/// Whether people can use a field, and whether its answer is wrong.
struct FieldState: Equatable {
    /// Whether people can use the field.
    var isEnabled = true

    /// Whether the answer is wrong.
    var hasError = false

    /// Whether a pointer is on a field that opens something, such as the menu of a dropdown.
    var isTouched = false

    /// The colors of the field.
    var palette: ControlPalette {
        guard isEnabled else {
            return ControlPalette(
                words: .textDisabled,
                fill: Paint(.surfaceDisabled),
                frame: Paint(.borderDisabled)
            )
        }
        return ControlPalette(
            words: .text,
            fill: Paint(.background),
            frame: Paint(frame),
            frameWidth: (isTouched ? 2 : 1) * DbfTokens.Sizes.borderControl
        )
    }

    /// The color of the frame of a field that people can use.
    ///
    /// The one for errors stays below a pointer.
    private var frame: DbfColorRole {
        if hasError { return .error }
        return isTouched ? .text : .borderControl
    }
}
