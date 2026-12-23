import SwiftUI

/// What the title of a disclosure opens.
struct DisclosureContent<Content: View>: View {
    /// One to three short paragraphs or a list.
    @ViewBuilder let content: () -> Content

    /// Where the disclosure stands.
    @Environment(\.disclosurePlace) private var place

    /// The room between two paragraphs.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space4

    /// The paragraphs below each other.
    ///
    /// They do not belong to the accordion in which the disclosure may stand. Another disclosure among them
    /// would otherwise close the one around it.
    var body: some View {
        VStack(alignment: .leading, spacing: gap, content: content)
            .environment(\.disclosurePlace, .text)
            .environment(\.openSection, nil)
            .dbfTextStyle(.body)
            .foregroundStyle(.dbf(.text))
            .frame(maxWidth: .infinity, alignment: .leading)
            .modifier(StartLine(isVisible: place.hasLine))
            .modifier(ScaledMargins(margins))
    }

    /// The room above and below the content.
    private var margins: EdgeInsets {
        EdgeInsets(top: place.distanceToTitle, leading: 0, bottom: place.distanceToNext, trailing: 0)
    }
}
