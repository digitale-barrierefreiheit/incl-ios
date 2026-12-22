import DbfUI
import SwiftUI

/// Several answers to a question, or one consent.
struct CheckboxPage: View {
    /// Whether this person agrees.
    @State private var agrees = false

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Mehrere Antworten", name: "checkbox-group") { ReasonQuestion() }
            Example("Eine Einwilligung", name: "checkbox-consent") {
                DbfCheckbox(
                    """
                    Ich willige ein, dass der Verein meine Angaben zu Behinderung und Gesundheit \
                    nutzt, um meine Interessen besser zu vertreten.
                    """,
                    isOn: $agrees,
                    legend: "Angaben zu Behinderung und Gesundheit",
                    hint: """
                        Du kannst die Einwilligung jederzeit widerrufen. Ab dann nutzen wir diese \
                        Angaben nicht mehr.
                        """,
                    isOptional: true
                )
            }
            Example("Nicht verfügbar", name: "checkbox-disabled") { RequestQuestion() }
        }
    }
}
