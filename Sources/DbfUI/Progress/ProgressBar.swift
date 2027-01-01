import SwiftUI

/// A frame for the whole way and, right inside it, a fill for what is done.
///
/// VoiceOver hears nothing of it, because the words beside it say the same.
struct ProgressBar: View {
    /// How much is done, from 0 to 1.
    let share: Double

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// The height of the bar.
    @ScaledMetric(relativeTo: .body) private var height = DbfTokens.Sizes.space4

    /// The bar, as wide as its place.
    var body: some View {
        BarFill(share: share)
            .fill(.dbf(.selected))
            .padding(frameWidth)
            .overlay {
                RoundedEnds(.trailing, radius: DbfTokens.Sizes.radiusStripe)
                    .strokeBorder(.dbf(.borderControl), lineWidth: frameWidth)
            }
            .frame(height: height)
            .accessibilityHidden(true)
    }

    /// The width of the frame, which is stronger for people who have asked for more contrast.
    private var frameWidth: CGFloat {
        appearance.hasMoreContrast ? DbfTokens.Sizes.borderControl : DbfTokens.Sizes.borderHairline
    }
}
