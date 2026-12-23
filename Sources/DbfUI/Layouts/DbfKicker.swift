import SwiftUI

/// A short line above a heading that names the topic, behind a stripe of the logo.
///
/// ```swift
/// DbfKicker("Veranstaltung")
/// DbfHeading("Barrierefreie PDFs in der Praxis", level: .h2)
/// ```
public struct DbfKicker: View {
    /// The topic in a few words.
    private let topic: LocalizedStringKey

    /// Whether the words need the whole line.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the stripe and the words.
    @ScaledMetric(relativeTo: .callout) private var gap = DbfTokens.Sizes.space3

    /// Creates a kicker.
    ///
    /// - Parameter topic: The topic in a few words. They appear in capital letters.
    public init(_ topic: LocalizedStringKey) {
        self.topic = topic
    }

    /// The stripe before the words, or above them where they need the whole line.
    public var body: some View {
        if isRoomScarce {
            VStack(alignment: .leading, spacing: gap) { stripeAndWords }
        } else {
            HStack(alignment: .firstTextBaseline, spacing: gap) { stripeAndWords }
        }
    }

    /// The two parts.
    ///
    /// VoiceOver gets the words without their capital letters, which it might spell.
    @ViewBuilder private var stripeAndWords: some View {
        Stripe()
        Text(topic)
            .dbfTextStyle(.kicker)
            .foregroundStyle(.dbf(.text))
            .takingNeededHeight()
            .accessibilityLabel(topic)
    }
}

/// A stripe of the logo, round at its start.
private struct Stripe: View {
    /// Where the line of the words runs, as a multiple of the height, so that the stripe lies in the middle
    /// of capitals.
    nonisolated private static let baseline: CGFloat = 1.16

    /// The width.
    @ScaledMetric(relativeTo: .callout) private var width = DbfTokens.Sizes.space8

    /// The height, a little more than half the size of the words.
    @ScaledMetric(relativeTo: .callout) private var height = 0.55 * DbfTokens.Sizes.textSizeSmall

    /// The stripe.
    ///
    /// VoiceOver skips it.
    var body: some View {
        RoundedEnds(.leading)
            .fill(.dbf(.ornament))
            .frame(width: width, height: height)
            .alignmentGuide(.firstTextBaseline) { $0.height * Self.baseline }
            .accessibilityHidden(true)
    }
}
