import DbfUI
import SwiftUI

/// Links in a text and in a list, and addresses that are none.
struct LinkPage: View {
    /// The website of the association.
    private static let website = URL(string: "https://digitale-barrierefreiheit.org")

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Im Text", name: "link-in-text") {
                DbfText(
                    markdown: """
                        Welche Farben Schrift tragen dürfen, steht auf der Seite \
                        [Farben](https://design.digitale-barrierefreiheit.org/marke/farben).
                        """
                )
            }
            Example("In einer Liste", name: "link-list") {
                if let website = Self.website { LinkList(website: website) }
            }
            Example("Adressen ohne Link", name: "link-none") { AddressLabels() }
        }
    }
}
