import SwiftUI

/// What people see of a button, in each of its states.
struct ButtonFace: View {
    /// The words of the button, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// How much weight the button has.
    let variant: DbfButtonVariant

    /// Where the action leads.
    let direction: DbfButtonDirection

    /// Whether people can use the button.
    @Environment(\.isEnabled) private var isEnabled

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// Whether the words need the room of the margins.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// Whether a pointer rests on the button.
    @State private var isUnderPointer = false

    /// The room beside the words.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space6

    /// The room beside the words where they have little, and beside those of a quiet button.
    @ScaledMetric(relativeTo: .body) private var narrowMargin = DbfTokens.Sizes.space3

    /// The room above and below the words.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// The words on their surface.
    ///
    /// A pressed button sinks a little.
    var body: some View {
        configuration.label
            .labelStyle(SymbolBesideWords())
            .dbfTextStyle(.button)
            .multilineTextAlignment(.center)
            .underline(variant == .quiet)
            .padding(.horizontal, variant == .quiet || isRoomScarce ? narrowMargin : margin)
            .padding(.vertical, verticalMargin)
            .modifier(ControlSurface(palette: palette, shape: RoundedEnds(direction.roundedEnds)))
            .offset(y: configuration.isPressed && !isMotionReduced ? 1 : 0)
            .onHover { isUnderPointer = $0 }
    }

    /// The colors of the button in this moment.
    private var palette: ControlPalette {
        guard isEnabled else { return variant.unavailablePalette }
        return variant.palette(
            isTouched: isUnderPointer || configuration.isPressed,
            hasMoreContrast: appearance.hasMoreContrast
        )
    }
}
