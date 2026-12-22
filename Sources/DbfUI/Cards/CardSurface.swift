import SwiftUI

/// Puts the words of a card on their surface, which always covers what is below.
struct CardSurface: ViewModifier {
    /// The colors, the frame and the shadow.
    let look: CardLook

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// Draws the surface.
    ///
    /// Only its shadow moves, the frame changes at once.
    ///
    /// - Parameter content: The words, with the room that they need on each side.
    /// - Returns: The card, as wide and as high as its place in the list.
    func body(content: Content) -> some View {
        content
            .takingColors(of: look.ground)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background {
                Rectangle()
                    .fill(RaisedPaint(surface: look.surface, shadow: look.shadow, depth: look.shadowDepth))
                    .animation(isMotionReduced ? nil : .colorChange, value: look.shadowDepth)
            }
            .overlay { Rectangle().strokeBorder(look.frame, lineWidth: look.frameWidth) }
            .contentShape(Rectangle())
    }
}
