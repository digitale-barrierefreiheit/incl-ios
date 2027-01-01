import DbfUI
import SwiftUI

/// Two questions about an event, of which the second one waits for the answer to the first one.
struct SupportQuestions: View {
    /// Whether somebody needs support at the event.
    @State private var needsSupport = false

    /// What the support should be.
    @State private var support = ""

    /// The questions, one below the other.
    var body: some View {
        DbfCheckbox(
            "Ich brauche vor Ort Unterstützung",
            isOn: $needsSupport,
            legend: "Unterstützung bei der Veranstaltung",
            isOptional: true
        )
        DbfTextArea(
            "Welche Unterstützung brauchst du?",
            text: $support,
            hint: """
                Erst wenn du oben „Ich brauche vor Ort Unterstützung“ auswählst, kannst du hier \
                schreiben.
                """,
            isOptional: true,
            rows: 3
        )
        .disabled(!needsSupport)
    }
}
