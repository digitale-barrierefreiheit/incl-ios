import SwiftUI

/// A dot for each item of a carousel, of which those in view are filled.
///
/// They are no buttons, because a finger would not hit them. Their row is as long as its line, so that the
/// arrow keys of a keyboard find the buttons above it.
struct CarouselDots: View {
    /// The items that people see.
    let inView: ItemsInView

    /// The same in words, which VoiceOver reads instead of the dots.
    let number: String

    /// The width and the height of a dot, and the room between two of them.
    let side: CGFloat

    /// The dots, which change at once, while the list still glides.
    ///
    /// A finger that searches the screen with VoiceOver finds the number also right above and below the small
    /// dots. Voice Control and Switch Control pass it over, because nobody can press it.
    var body: some View {
        DotRows(gap: side) {
            ForEach(0..<inView.total, id: \.self) { item in
                dot(isFilled: inView.contains(item)).frame(width: side, height: side)
            }
        }
        .frame(maxWidth: .infinity)
        .animation(nil, value: inView)
        .padding(.vertical, DbfTokens.Sizes.space4)
        .accessibilityElement()
        .accessibilityLabel(Text(number))
        .accessibilityRespondsToUserInteraction(false)
        .padding(.vertical, -DbfTokens.Sizes.space4)
    }

    /// Draws a dot.
    ///
    /// - Parameter isFilled: Whether people see its item.
    /// - Returns: The dot.
    @ViewBuilder
    private func dot(isFilled: Bool) -> some View {
        if isFilled {
            Circle().fill(.dbf(.action))
        } else {
            Circle().strokeBorder(.dbf(.borderControl), lineWidth: DbfTokens.Sizes.borderControl)
        }
    }
}
