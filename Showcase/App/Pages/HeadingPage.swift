import DbfUI
import SwiftUI

/// Headings and what stands above them.
struct HeadingPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Vier Ebenen", name: "heading-levels") {
                DbfHeading("Veranstaltungen", level: .h1)
                DbfHeading("Nächste Termine", level: .h2)
                DbfHeading("Anmeldung", level: .h3)
                DbfHeading("Anreise", level: .h4)
            }
            Example("Langes Wort", name: "heading-long-word") {
                DbfHeading("Änderung des Behindertengleichstellungsgesetzes", level: .h1)
            }
            Example("Dachzeile", name: "heading-kicker") {
                VStack(alignment: .leading, spacing: DbfTokens.Sizes.space3) {
                    DbfKicker("Veranstaltung")
                    DbfHeading("Barrierefreie PDFs in der Praxis", level: .h2)
                }
            }
        }
    }
}
