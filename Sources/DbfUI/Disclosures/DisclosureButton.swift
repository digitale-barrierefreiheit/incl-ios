import SwiftUI

/// The title of a disclosure, which opens the content and closes it again.
///
/// It is a button like any other, so that every way to use a device gets to it: a finger, VoiceOver, a voice,
/// a switch or a keyboard. Where a section above closes, another title may come to the place of this one. The
/// second tap of a double tap then does not open it.
struct DisclosureButton<Title: View>: View {
    /// Whether the content is open.
    @Binding var isExpanded: Bool

    /// The title.
    @ViewBuilder let title: Title

    /// Where the disclosure stands.
    @Environment(\.disclosurePlace) private var place

    /// The title, after which VoiceOver says whether the content is open.
    var body: some View {
        ActionButton {
            isExpanded.toggle()
        } label: {
            title
        }
        .buttonStyle(DisclosureTitleStyle(isExpanded: isExpanded))
        .accessibilityValue(isExpanded ? Words.expanded : Words.collapsed, isEnabled: !isToldBySystem)
        .accessibilityAddTraits(place.titleTraits)
    }

    /// Whether the system itself tells VoiceOver that the title opens something, and whether it is open.
    ///
    /// It does so from iOS 27 on, for every button that is the title of a `DisclosureGroup`. Together with
    /// our words, people would hear the same twice.
    private var isToldBySystem: Bool {
        guard #available(iOS 27, *) else { return false }
        return true
    }
}
