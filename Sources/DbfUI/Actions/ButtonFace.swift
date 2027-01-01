import SwiftUI

/// The words of a button on their surface.
struct ButtonFace: View {
    /// The room beside the words of a quiet button, whose surface nobody sees.
    static let quietMargin = DbfTokens.Sizes.space3

    /// The words of the button, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// How the button looks.
    let look: DbfButtonStyle

    /// Whether the words need the room of the margins.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room beside the words.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space6

    /// The room beside the words where they have little, and beside those of a quiet button.
    @ScaledMetric(relativeTo: .body) private var narrowMargin = Self.quietMargin

    /// The room above and below the words.
    @ScaledMetric(relativeTo: .body) private var verticalMargin = DbfTokens.Sizes.space2

    /// The words, whose lines stand in the middle of the surface.
    ///
    /// Nobody sees the surface of a quiet button, so its lines begin below each other.
    var body: some View {
        configuration.label
            .labelStyle(SymbolBesideWords())
            .dbfTextStyle(.button)
            .multilineTextAlignment(look.variant == .quiet ? .leading : .center)
            .underline(look.variant == .quiet)
            .padding(.horizontal, isTight ? narrowMargin : margin)
            .padding(.vertical, verticalMargin)
            .modifier(
                ButtonSurface(
                    variant: look.variant,
                    shape: RoundedEnds(look.direction.roundedEnds),
                    isPressed: configuration.isPressed,
                    isAvailable: look.isAvailable
                )
            )
    }

    /// Whether the words stand closer to the edges of the surface.
    private var isTight: Bool {
        look.variant == .quiet || look.isTight || isRoomScarce
    }
}
