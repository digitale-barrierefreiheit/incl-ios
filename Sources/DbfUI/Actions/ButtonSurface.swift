import SwiftUI

/// Puts what stands on a button on its surface, which shows the state of the button.
struct ButtonSurface<Outline: InsettableShape>: ViewModifier {
    /// How much weight the button has.
    let variant: DbfButtonVariant

    /// The outline of the button.
    let shape: Outline

    /// Whether somebody presses the button.
    let isPressed: Bool

    /// Whether the button can do something now.
    ///
    /// Some buttons turn gray, but people can still press them to learn why.
    var isAvailable = true

    /// Whether the button lies on pictures, of which nothing may shine through.
    var coversPictures = false

    /// Whether people can press the button.
    @Environment(\.isEnabled) private var isEnabled

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// Whether a pointer rests on the button.
    @State private var isUnderPointer = false

    /// Draws the surface and the frame.
    ///
    /// A pressed button sinks a little.
    ///
    /// - Parameter content: The words or the symbol, with the room that they need on each side.
    /// - Returns: The button.
    func body(content: Content) -> some View {
        content
            .withoutLinks(in: palette.words)
            .modifier(ControlSurface(palette: palette, shape: shape))
            .offset(y: isPressed && isUsable && !isMotionReduced ? 1 : 0)
            .onHover { isUnderPointer = $0 }
    }

    /// Whether the button does what its words say.
    private var isUsable: Bool { isEnabled && isAvailable }

    /// The colors of the button in this moment.
    private var palette: Palette {
        let colors =
            isUsable
            ? variant.palette(
                isTouched: isUnderPointer || isPressed,
                hasMoreContrast: appearance.hasMoreContrast
            )
            : variant.unavailablePalette
        return coversPictures ? colors.covering(with: isUsable ? .background : .surfaceDisabled) : colors
    }
}
