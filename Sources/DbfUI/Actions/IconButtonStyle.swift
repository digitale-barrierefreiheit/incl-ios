import SwiftUI

/// Draws a button that shows only a symbol as a circle, because a cross or a printer points nowhere.
struct IconButtonStyle: ButtonStyle {
    /// How much weight the button has.
    var variant = DbfButtonVariant.quiet

    /// Draws the button.
    ///
    /// - Parameter configuration: The symbol of the button, and whether somebody presses it.
    /// - Returns: The button.
    func makeBody(configuration: Configuration) -> some View {
        IconButtonFace(configuration: configuration, variant: variant)
    }
}

/// The symbol of a button in its circle.
private struct IconButtonFace: View {
    /// The symbol of the button, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// How much weight the button has.
    let variant: DbfButtonVariant

    /// The room around the symbol.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space2

    /// The symbol.
    ///
    /// The focus ring of the system is as round as the button.
    var body: some View {
        configuration.label
            .labelStyle(.iconOnly)
            .dbfTextStyle(.button)
            .padding(margin)
            .modifier(
                ButtonSurface(variant: variant, shape: Circle(), isPressed: configuration.isPressed)
            )
            .contentShape(.accessibility, Circle())
    }
}
