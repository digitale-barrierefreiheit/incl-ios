import DbfUI
import SwiftUI

/// Several sections that open at their titles.
struct AccordionPage: View {
    /// Whether the section about captions is open in the second example.
    @State private var showsCaptions = true

    /// Whether the section about the audio description is open in the second example.
    @State private var showsAudioDescription = true

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Nur einer offen", name: "accordion-questions") {
                DbfHeading("Fragen zu Videos", level: .h3)
                VideoQuestions()
            }
            Example("Mehrere offen", name: "accordion-multiple") { comparison }
        }
    }

    /// Sections of which people open as many as they want to compare.
    private var comparison: some View {
        DbfAccordion(allowsMultiple: true) {
            DbfDisclosure("Untertitel", isExpanded: $showsCaptions) {
                Text("Text zum Mitlesen")
            }
            DbfDisclosure("Audiodeskription", isExpanded: $showsAudioDescription) {
                Text("Beschreibung zum Hören")
            }
            DbfDisclosure("Transkript") {
                Text("Alles zum Nachlesen")
            }
        }
    }
}
