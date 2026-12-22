/// Whether a checkbox is on, and what people do with it.
struct CheckboxState: Equatable {
    /// Whether the checkbox is on.
    let isOn: Bool

    /// Whether people can use the checkbox.
    var isEnabled = true

    /// Whether a finger or a pointer is on the checkbox or its words.
    var isTouched = false

    /// The colors of the box.
    ///
    /// The color of its words is that of the check mark.
    var palette: ControlPalette {
        guard isEnabled else {
            return isOn ? filled(.selectedDisabled, with: .onSelectedDisabled) : emptyAndGray
        }
        return isOn ? filled(isTouched ? .actionHover : .action, with: .onAction) : empty
    }

    /// The color of the words beside the box.
    var words: DbfColorRole {
        isEnabled ? .text : .textMuted
    }

    /// The colors of a box without a check mark.
    private var empty: ControlPalette {
        ControlPalette(
            words: .text,
            fill: Paint(.background),
            frame: Paint(isTouched ? .text : .borderControl)
        )
    }

    /// The colors of a box without a check mark that people cannot use.
    private var emptyAndGray: ControlPalette {
        ControlPalette(words: .textMuted, fill: Paint(.surfaceDisabled), frame: Paint(.border))
    }

    /// The colors of a box with a check mark.
    ///
    /// - Parameters:
    ///   - color: The color of the box and its frame.
    ///   - mark: The color of the check mark.
    /// - Returns: The colors.
    private func filled(_ color: DbfColorRole, with mark: DbfColorRole) -> ControlPalette {
        ControlPalette(words: mark, fill: Paint(color), frame: Paint(color))
    }
}
