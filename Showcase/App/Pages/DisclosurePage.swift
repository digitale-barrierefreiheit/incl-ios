import DbfUI
import SwiftUI

/// A title that opens more information.
struct DisclosurePage: View {
    /// Whether the explanation in the second example is open.
    @State private var showsExplanation = true

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Geschlossen", name: "disclosure-closed") {
                Text("Zu einem barrierefreien Video gehören Untertitel und eine Audiodeskription.")
                DbfDisclosure("Was ist eine Audiodeskription?") {
                    Text(
                        """
                        Eine Stimme beschreibt in den Pausen zwischen den Dialogen, was im Bild zu \
                        sehen ist. So bekommen auch blinde Menschen mit, was passiert.
                        """
                    )
                }
            }
            Example("Offen", name: "disclosure-open") { openDisclosure }
        }
    }

    /// An explanation in two paragraphs that is open from the start.
    private var openDisclosure: some View {
        DbfDisclosure("Was ist ein Screenreader?", isExpanded: $showsExplanation) {
            Text(
                """
                Ein Screenreader liest vor, was auf dem Bildschirm steht, oder gibt es in \
                Brailleschrift aus.
                """
            )
            Text("Damit arbeiten vor allem Menschen, die blind sind oder sehr schlecht sehen.")
        }
    }
}
