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

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// The card.
    ///
    /// People can copy its words. VoiceOver reads all of the card before the one beside it.
    var body: some View {
        CardText(content) { heading }
            .textSelection(.enabled)
            .modifier(CardSurface(look: look))
            .accessibilityElement(children: .contain)
    }

    /// The title, which VoiceOver offers as a heading.
    ///
    /// SwiftUI makes a link out of an address in it. People can copy it, but nothing here leads there.
    private var heading: some View {
        Text(title)
            .foregroundStyle(.dbf(.heading))
            .tint(DbfColorRole.heading)
            .environment(\.openURL, OpenURLAction { _ in .discarded })
            .accessibilityAddTraits(.isHeader)
    }

    /// The look of the card.
    ///
    /// In light mode, dark blue already stands out from the page.
    private var look: CardLook {
        let needsFrame = appearance == Appearance(isDark: true, hasMoreContrast: true)
        return isEmphasized ? .emphasis(isJoined: setting.isJoined, needsFrame: needsFrame) : .plain
    }
}
