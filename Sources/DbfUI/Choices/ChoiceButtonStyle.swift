import SwiftUI

/// Draws a toggle button or a segment.
struct ChoiceButtonStyle: ButtonStyle {
    /// What stands on the control.
    let words: ChoiceWords

    /// Whether the control is on.
    let isOn: Bool

    /// Whether a pointer rests on the control.
    let isUnderPointer: Bool

    /// The place of the control beside others.
    var place = ChoicePlace()

    /// Whether the control answers to a finger or a pointer.
    var isResponsive = true

    /// Draws the control.
    ///
    /// - Parameter configuration: The words of the control, and whether somebody presses it.
    /// - Returns: The control.
    func makeBody(configuration: Configuration) -> some View {
        ChoiceFace(
            label: configuration.label,
            style: self,
            isTouched: isResponsive && (isUnderPointer || configuration.isPressed)
        )
    }
}
