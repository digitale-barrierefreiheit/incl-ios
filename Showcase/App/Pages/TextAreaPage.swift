import DbfUI
import SwiftUI

/// A longer text.
struct TextAreaPage: View {
    /// A message to the association.
    @State private var message = "Guten Tag, ich möchte Mitglied werden und habe eine Frage zum Antrag."

    /// What a picture shows.
    @State private var description = "Zwei Personen lesen gemeinsam einen Brief auf einem Tablet."

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Eine Nachricht", name: "text-area-message") {
                DbfTextArea("Deine Nachricht", text: $message, hint: "Schreib uns, worum es geht.")
            }
            Example("Begrenzte Länge", name: "text-area-limit") {
                DbfTextArea(
                    "Alternativtext",
                    text: $description,
                    hint: "Sag in höchstens 80 Zeichen, was auf dem Bild zu sehen ist.",
                    rows: 3,
                    limit: 80
                )
            }
            Example("Nicht verfügbar", name: "text-area-disabled") { SupportQuestions() }
        }
    }
}
