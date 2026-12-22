import SwiftUI

/// The check mark that the controls of the design system draw when something is chosen.
///
/// VoiceOver skips it, because the control itself says that it is chosen.
package struct CheckMark: View {
    /// The width and the height of the square on which the mark is drawn.
    ///
    /// The mark takes half of its width.
    @ScaledMetric private var size: CGFloat

    /// Creates a check mark.
    ///
    /// - Parameter square: The width and the height of the square on which the mark is drawn, at the default
    ///   text size.
    package init(square: CGFloat = DbfTokens.Sizes.controlChoice) {
        _size = ScaledMetric(wrappedValue: square, relativeTo: .body)
    }

    /// The mark in the color of the words beside it.
    package var body: some View {
        Drawing(name: "check-mark", size: size)
            .accessibilityHidden(true)
    }
}
