import SwiftUI

/// A drawing of the design system in the color of the words beside it, which VoiceOver skips.
struct Drawing: View {
    /// Where the line of the words runs, from the top, so that the drawing stands in the middle of their
    /// capitals.
    nonisolated private static let baseline: CGFloat = 0.79

    /// The name of the drawing in the design system.
    let name: String

    /// The width and the height.
    let size: CGFloat

    /// The drawing, which stays sharp at every size.
    var body: some View {
        Image(name, bundle: .designSystem)
            .resizable()
            .frame(width: size, height: size)
            .alignmentGuide(.firstTextBaseline) { $0.height * Self.baseline }
            .accessibilityHidden(true)
    }
}
