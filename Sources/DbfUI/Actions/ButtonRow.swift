import SwiftUI

/// Buttons side by side as long as all of them fit, with the hints that they leave to the row.
///
/// If one of them does not fit, each gets a line of its own, so that none stands alone in the second line.
struct ButtonRow<Content: View>: View {
    /// The buttons.
    @ViewBuilder let content: Content

    /// The hints that the buttons leave to the row.
    @Environment(\.hintsShownByRow) private var hintsShownByRow

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The buttons, each with its hint, and below them what several of them share.
    var body: some View {
        Group(subviews: content) { buttons in
            let sharedHints = HintList.shared(by: buttons.map(hint))
            WrappingRow(textScale: textScale, wrapsAllAtOnce: true) {
                ForEach(buttons) { button in
                    button
                    HintList([hint(of: button)], except: sharedHints)
                }
                HintList(sharedHints)
            }
        }
        .takingNeededHeight()
    }

    /// Finds the hint that a button leaves to the row.
    ///
    /// - Parameter button: The button.
    /// - Returns: The hint, or nothing if the button has none or shows it itself.
    private func hint(of button: Subview) -> LocalizedStringKey? {
        button.containerValues.visibleHint.flatMap { hintsShownByRow.contains($0) ? $0.text : nil }
    }
}
