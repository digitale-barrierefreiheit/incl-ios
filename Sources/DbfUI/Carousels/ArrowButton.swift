import SwiftUI

/// A round button with an arrow, which leads one item of a carousel back or on.
struct ArrowButton: View {
    /// Where the button leads.
    let way: CarouselWay

    /// The width and the height of the button.
    let side: CGFloat

    /// The arrow on a surface of its own, with its name in words for VoiceOver and for a pointer.
    var body: some View {
        Button(action: way.takeStep) {
            DbfSymbol(way.direction == .backward ? .back : .forward)
        }
        .buttonStyle(ArrowStyle(side: side, isAvailable: way.isOpen))
        .accessibilityLabel(way.label)
        .accessibilityState(of: way)
        .helpTag(way.label, isNeeded: true)
        .accessibilityHint(ifPresent: nil)
    }
}

/// Draws an arrow in a circle through which no picture shines.
private struct ArrowStyle: ButtonStyle {
    /// The width and the height of the circle.
    let side: CGFloat

    /// Whether the button leads anywhere.
    let isAvailable: Bool

    /// The size of the arrow, whose narrow tip would look smaller than other symbols.
    @ScaledMetric(relativeTo: .body) private var symbolSize =
        DbfTokens.Icon.scaleStatus * DbfTokens.Sizes.textSizeBody

    /// Draws the button.
    ///
    /// - Parameter configuration: The arrow, and whether somebody presses it.
    /// - Returns: The button.
    func makeBody(configuration: Configuration) -> some View {
        let room = side - 2 * DbfTokens.Sizes.borderControl
        configuration.label
            .font(.system(size: symbolSize, weight: .medium))
            .frame(width: room, height: room)
            .modifier(
                ButtonSurface(
                    variant: .secondary,
                    shape: Circle(),
                    isPressed: configuration.isPressed,
                    isAvailable: isAvailable,
                    coversPictures: true
                )
            )
            .contentShape(.accessibility, Circle())
    }
}
