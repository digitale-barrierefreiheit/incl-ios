import CoreGraphics
import DbfDesign

/// Whether a checkbox is on, and what people do with it.
struct CheckboxState: Equatable {
    /// Whether the checkbox is on.
    let isOn: Bool

    /// Whether people can use the checkbox.
    var isEnabled = true

    /// Whether a finger or a pointer is on the checkbox or its words.
    var isTouched = false

    /// Whether people have asked for more contrast.
    var hasMoreContrast = false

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
        isEnabled ? .text : .textDisabled
    }

    /// The width of the frame.
    ///
    /// With more contrast, its color at rest is close to the one that it takes below a pointer. So it also
    /// doubles there.
    private var frameWidth: CGFloat {
        (isEnabled && isTouched && hasMoreContrast ? 2 : 1) * DbfTokens.Sizes.borderControl
    }

    /// The colors of a box without a check mark.
    private var empty: ControlPalette {
        ControlPalette(
            words: .text,
            fill: Paint(.background),
            frame: Paint(isTouched ? .text : .borderControl),
            frameWidth: frameWidth
        )
    }

    /// The colors of a box without a check mark that people cannot use.
    private var emptyAndGray: ControlPalette {
        ControlPalette(words: .textDisabled, fill: Paint(.surfaceDisabled), frame: Paint(.borderDisabled))
    }

    /// The colors of a box with a check mark.
    ///
    /// - Parameters:
    ///   - color: The color of the box and its frame.
    ///   - mark: The color of the check mark.
    /// - Returns: The colors.
    private func filled(_ color: DbfColorRole, with mark: DbfColorRole) -> ControlPalette {
        ControlPalette(words: mark, fill: Paint(color), frame: Paint(color), frameWidth: frameWidth)
    }
}
