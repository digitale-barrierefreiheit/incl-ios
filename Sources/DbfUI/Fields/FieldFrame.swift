import SwiftUI

/// Draws the surface and the frame of a field around its text and the room beside it.
struct FieldFrame: ViewModifier {
    /// Whether the answer is wrong.
    let hasError: Bool

    /// Whether a pointer is on a field that opens something.
    var isTouched = false

    /// Whether people can use the field.
    @Environment(\.isEnabled) private var isEnabled

    /// Draws the frame.
    ///
    /// - Parameter content: The text of the field, with the room that it needs on each side.
    /// - Returns: The field.
    func body(content: Content) -> some View {
        content.modifier(
            ControlSurface(
                palette: FieldState(isEnabled: isEnabled, hasError: hasError, isTouched: isTouched).palette,
                shape: RoundedEnds([])
            )
        )
    }
}
