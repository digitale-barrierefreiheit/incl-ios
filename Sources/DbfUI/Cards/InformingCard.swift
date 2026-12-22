import SwiftUI

/// A card that informs or points something out, and leads nowhere.
struct InformingCard<Content: View>: View {
    /// What the card is about.
    let title: LocalizedStringKey

    /// Whether the card is dark blue and points something out.
    let isEmphasized: Bool

    /// One to three sentences.
    let content: Content

    /// What the list around the card has decided for it.
    @Environment(\.cardSetting) private var setting

    /// Light or dark mode.
    @Environment(\.colorScheme) private var colorScheme

    /// Whether people have asked their device for more contrast.
    @Environment(\.colorSchemeContrast) private var contrast

    /// The card.
    ///
    /// People can copy its words, and VoiceOver offers its title as a heading.
    var body: some View {
        CardText(content) {
            Text(title)
                .foregroundStyle(.dbf(.heading))
                .accessibilityAddTraits(.isHeader)
        }
        .textSelection(.enabled)
        .modifier(CardSurface(look: look))
    }

    /// The look of the card.
    ///
    /// In light mode, dark blue already stands out from the page.
    private var look: CardLook {
        let hasMoreContrast = contrast == .increased
        return isEmphasized
            ? .emphasis(isJoined: setting.isJoined, needsFrame: hasMoreContrast && colorScheme == .dark)
            : .plain(hasMoreContrast: hasMoreContrast)
    }
}
