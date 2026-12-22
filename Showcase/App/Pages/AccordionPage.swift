import DbfUI
import SwiftUI

/// Several sections that open at their titles.
struct AccordionPage: View {
    /// The example.
    var body: some View {
        ExamplePage {
            Example("Fragen und Antworten", name: "accordion-questions") {
                DbfHeading("Fragen zu barrierefreien Videos", level: .h3)
                VideoQuestions()
            }
        }
    }
}
