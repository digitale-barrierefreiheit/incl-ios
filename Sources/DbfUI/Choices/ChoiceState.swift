/// Whether a toggle button or a segment is on, and what people do with it.
struct ChoiceState: Equatable {
    /// Whether the control is on.
    let isOn: Bool

    /// Whether people can use the control.
    var isEnabled = true

    /// Whether a finger or a pointer is on the control.
    var isTouched = false

    /// The colors of the control.
    var palette: ControlPalette {
        guard isEnabled else { return unavailablePalette }
        return isTouched ? touchedPalette : restingPalette
    }

    /// The colors while nobody touches the control.
    private var restingPalette: ControlPalette {
        ControlPalette(
            words: isOn ? .onSelected : .text,
            fill: isOn ? Paint(.selected) : .clear,
            frame: Paint(.borderControl)
        )
    }

    /// The colors below a finger or a pointer.
    ///
    /// The frame takes the color of texts and doubles.
    private var touchedPalette: ControlPalette {
        ControlPalette(
            words: isOn ? .onSelected : .text,
            fill: isOn ? Paint(.selectedHover) : Paint(.text, opacity: DbfTokens.Tint.hover),
            frame: Paint(.text),
            frameWidth: 2 * DbfTokens.Sizes.borderControl
        )
    }

    /// The gray colors of a control that people cannot use.
    ///
    /// One that is on stays filled.
    private var unavailablePalette: ControlPalette {
        ControlPalette(
            words: isOn ? .onSelectedDisabled : .textMuted,
            fill: Paint(isOn ? .selectedDisabled : .surfaceDisabled),
            frame: Paint(.border)
        )
    }
}
