import DbfUI
import SwiftUI

/// Parts of a page and their surfaces, each as wide as the window.
struct SectionPage: View {
    /// Whether each part has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The parts as they form a page, or each of them alone.
    var body: some View {
        if isExampleAlone {
            Stage(name: "band-emphasis") { membership }
            Stage(name: "section-text") { participation }
            Stage(name: "band-calm") { report }
        } else {
            ScrollView {
                VStack(spacing: 0) {
                    membership
                    participation
                    report
                }
            }
            .dbfSurface(.page)
        }
    }

    /// An emphasized band, which says what the page is about.
    private var membership: some View {
        DbfBand(isEmphasized: true) {
            DbfKicker("Mitglied werden")
            DbfHeading("Gemeinsam bauen wir Barrieren ab.", level: .h2)
            Text("Mitglieder bestimmen mit, wofür sich der Verein einsetzt.").dbfReadingWidth()
            DbfButton("Mitgliedsantrag öffnen") {}
        }
    }

    /// A section on the background of the page.
    private var participation: some View {
        DbfSection {
            DbfHeading("Mitmachen", level: .h2)
            Text("Du kannst auch ohne Mitgliedschaft helfen, zum Beispiel bei einer Veranstaltung.")
                .dbfReadingWidth()
        }
    }

    /// A calm band, which stands out a little from the page.
    private var report: some View {
        DbfBand {
            DbfHeading("Barriere melden", level: .h2)
            Text("Hast du eine Barriere gefunden? Dann melde dich bei uns.").dbfReadingWidth()
        }
    }
}
