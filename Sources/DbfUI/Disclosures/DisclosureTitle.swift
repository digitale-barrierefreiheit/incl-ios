import SwiftUI

/// The title of a disclosure.
struct DisclosureTitle: View {
    /// What people find below the title.
    let title: LocalizedStringKey

    /// Where the disclosure stands.
    @Environment(\.disclosurePlace) private var place

    /// The words, which fill the row up to the symbol at its end.
    var body: some View {
        Text(title)
            .multilineTextAlignment(.leading)
            .accessibilityAddTraits(place.titleTraits)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
