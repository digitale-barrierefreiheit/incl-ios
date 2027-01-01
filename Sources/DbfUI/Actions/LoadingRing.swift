import SwiftUI

/// The ring of the logo as a sign that something goes on, in the color of what stands around it.
///
/// It turns once a second, for five seconds at most, and stands still for people who want less motion.
struct LoadingRing: View {
    /// How long the ring turns before it stands still.
    nonisolated static let secondsInMotion = 5.0

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// How far the ring has turned.
    @State private var finishedTurns = 0.0

    /// The width and the height.
    @ScaledMetric private var size: CGFloat

    /// Prepares the ring.
    ///
    /// - Parameter size: The width and the height at the default text size, by default those of a symbol
    ///   beside words.
    init(size: CGFloat = DbfTokens.Icon.scaleDefault * DbfTokens.Sizes.textSizeBody) {
        _size = ScaledMetric(wrappedValue: size, relativeTo: .body)
    }

    /// The ring.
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
        withAnimation(.linear(duration: Self.secondsInMotion)) { finishedTurns = Self.secondsInMotion }
    }
}
