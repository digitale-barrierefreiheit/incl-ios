import SwiftUI

/// The ring of the logo before the words of a button whose action goes on.
///
/// It turns once a second, for five seconds at most, and stands still for people who want less motion.
struct LoadingRing: View {
    /// How often the ring turns before it stands still.
    private static let turns = 5.0

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// How far the ring has turned.
    @State private var finishedTurns = 0.0

    /// The width and the height, as large as a symbol beside the words.
    @ScaledMetric(relativeTo: .body) private var size =
        DbfTokens.Icon.scaleDefault * DbfTokens.Sizes.textSizeBody

    /// The ring in the color of the words.
    var body: some View {
        Image("ring-outer", bundle: .module)
            .resizable()
            .frame(width: size, height: size)
            .rotationEffect(.degrees(360 * finishedTurns))
            .onAppear(perform: turn)
            .accessibilityHidden(true)
    }

    /// Sets the ring in motion.
    private func turn() {
        guard !isMotionReduced else { return }
        withAnimation(.linear(duration: Self.turns)) { finishedTurns = Self.turns }
    }
}
