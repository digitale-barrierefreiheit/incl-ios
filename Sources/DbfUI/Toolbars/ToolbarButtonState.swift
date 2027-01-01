import SwiftUI

/// What a button in a toolbar is and what happens to it, which decides how it looks.
struct ToolbarButtonState: Equatable {
    /// Whether the button is on, or nothing if it starts an action.
    var isOn: Bool?

    /// Whether the button can do something now.
    var isAvailable = true

    /// Whether a finger or a pointer is on the button.
    var isTouched = false

    /// Whether people read at this moment why the button can do nothing.
    var isExplained = false

    /// How the toolbar around the button looks.
    var toolbar = ToolbarStyle()

    /// The colors of the button.
    ///
    /// While people read why it can do nothing, a strong frame shows to which button the sentence belongs.
    var palette: Palette {
        var colors = isAvailable ? usablePalette : unavailablePalette
        if isExplained {
            colors.frame = Paint(.text)
            colors.frameWidth = 2 * DbfTokens.Sizes.borderControl
        }
        return colors
    }

    /// Which of two neighbors lies above the other one: the one that people use, and then the one that they
    /// can use.
    var layer: Double {
        if isTouched || isExplained { 2 } else if isAvailable { 1 } else { 0 }
    }

    /// Finds out whether a line has to part the button from the one before it.
    ///
    /// In a block, the line that both share hardly shows if both are on. A strong frame needs no other line.
    ///
    /// - Parameter neighbor: The button before this one, if there is one.
    /// - Returns: Whether the line is needed.
    func isParted(from neighbor: ToolbarButtonState?) -> Bool {
        let isStronglyFramed = isTouched || isExplained
        return toolbar.isInBlocks && isOn == true && neighbor?.isOn == true && !isStronglyFramed
    }

    /// The colors of a button that people can use, on the color of the page.
    ///
    /// Without lines, the words of an action alone say that people can press it. Their blue is therefore a
    /// step stronger there.
    private var usablePalette: Palette {
        var colors = paletteElsewhere
        colors.ground = Paint(.background)
        guard toolbar.hidesLines else { return colors }
        colors.frameWidth = DbfTokens.Sizes.borderControl
        guard !isTouched else { return colors }
        colors.frame = .clear
        if isOn == nil { colors.words = .actionHover }
        return colors
    }

    /// The gray colors of a button that can do nothing now.
    ///
    /// The toolbar shines through it, unless it is on. Without lines, its words are paler, because their gray
    /// is usually as strong as the blue of others.
    private var unavailablePalette: Palette {
        var colors = paletteElsewhere
        if isOn != true { colors.fill = .clear }
        guard toolbar.hidesLines else { return colors }
        colors.frame = .clear
        if isOn != true { colors.words = .selectedDisabled }
        return colors
    }

    /// The colors that the same button has outside of a toolbar.
    private var paletteElsewhere: Palette {
        if let isOn {
            return ChoiceState(
                isOn: isOn,
                isEnabled: isAvailable,
                isTouched: isTouched,
                hasMoreContrast: toolbar.hasMoreContrast
            ).palette
        }
        let variant = DbfButtonVariant.secondary
        return isAvailable
            ? variant.palette(isTouched: isTouched, hasMoreContrast: toolbar.hasMoreContrast)
            : variant.unavailablePalette
    }
}
