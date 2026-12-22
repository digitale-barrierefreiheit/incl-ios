import DbfUI
import SwiftUI

/// Parts of a page and their surfaces.
struct SectionPage: View {
    /// The sections and bands, each as wide as the window.
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                DbfBand(isEmphasized: true) {
                    DbfKicker("Mitglied werden")
                    DbfHeading("Gemeinsam bauen wir Barrieren ab.", level: .h2)
                    Text("Mitglieder bestimmen mit, wofür sich der Verein einsetzt.").dbfReadingWidth()
                    DbfButton("Mitgliedsantrag öffnen") {}
                }
                DbfSection {
                    DbfHeading("Mitmachen", level: .h2)
                    Text("Du kannst auch ohne Mitgliedschaft helfen, zum Beispiel bei einer Veranstaltung.")
                        .dbfReadingWidth()
                }
                DbfBand {
                    DbfHeading("Barriere melden", level: .h2)
                    Text("Hast du eine Barriere gefunden? Dann melde dich bei uns.").dbfReadingWidth()
                }
            }
            .exhibited(as: "section-surfaces")
        }
        .dbfSurface(.page)
    }
}
