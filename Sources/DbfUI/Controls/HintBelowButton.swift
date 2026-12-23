import SwiftUI

/// Shows the hint of a button directly below it, or leaves it to the row in which the button stands.
struct HintBelowButton: ViewModifier {
    /// The hint, if people see one.
    let hint: ButtonHint?

    /// The hints that the row around the button shows.
    @Environment(\.hintsShownByRow) private var hintsShownByRow

    /// The room between the button and its hint.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Puts the hint below the button and tells the row about it.
    ///
    /// - Parameter content: The button.
    /// - Returns: The button with its hint.
    func body(content: Content) -> some View {
        VStack(alignment: .leading, spacing: gap) {
            content
            if let hint, !hintsShownByRow.contains(hint) { HintText(hint.text) }
        }
        .takingNeededHeight()
        .containerValue(\.visibleHint, hint)
    }
}
