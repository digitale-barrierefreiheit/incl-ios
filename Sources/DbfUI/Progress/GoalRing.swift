import SwiftUI

/// The ring of the logo, whose segments fill from its upper end against the clock.
///
/// VoiceOver hears nothing of it, because the words beside it say the same.
struct GoalRing: View {
    /// How many of the nine segments are full.
    let fullSegments: Int

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// The empty and the full segments.
    var body: some View {
        ZStack {
            segments(from: 0, to: start).foregroundStyle(.dbf(.borderDisabled))
            segments(from: start, to: 360)
                .foregroundStyle(.dbf(Self.fill(hasMoreContrast: appearance.hasMoreContrast)))
        }
        .accessibilityHidden(true)
    }

    /// Finds the color of full segments.
    ///
    /// With more contrast, the empty ones are darker. The blue would hardly stand out from them then.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: The purpose of the color.
    static func fill(hasMoreContrast: Bool) -> DbfColorRole {
        hasMoreContrast ? .text : .selected
    }

    /// The angle in degrees at which the full segments begin, clockwise from the top.
    private var start: Double {
        DbfTokens.Ring.filledFrom[fullSegments]
    }

    /// Draws a part of the ring.
    ///
    /// - Parameters:
    ///   - start: The angle at which the part begins.
    ///   - end: The angle at which it ends.
    /// - Returns: The segments between both.
    private func segments(from start: Double, to end: Double) -> some View {
        Image(decorative: "ring-outer", bundle: .module)
            .resizable()
            .mask { Sector(start: start, end: end) }
    }
}
