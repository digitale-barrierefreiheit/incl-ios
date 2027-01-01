import SwiftUI

/// The words of the title of a disclosure.
struct DisclosureTitle: View {
    /// What people find below the title.
    let title: LocalizedStringKey

    /// The words, which fill the row up to the symbol at its end.
    var body: some View {
        Text(title)
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
