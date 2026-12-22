import DbfUI
import SwiftUI

/// A question with several answers, after somebody has sent the form without an answer.
struct ReasonQuestion: View {
    /// The reasons to get in touch.
    private enum Reason {
        /// Something keeps people out.
        case barrier

        /// Somebody needs a content in another form.
        case otherForm

        /// Anything else.
        case somethingElse
    }

    /// The reasons of this person.
    @State private var reasons: Set<Reason> = []

    /// The question and its answers.
    var body: some View {
        DbfCheckboxGroup(
            "Warum meldest du dich bei uns?",
            selection: $reasons,
            options: [
                .init(.barrier, "Ich habe eine Barriere gefunden"),
                .init(
                    .otherForm,
                    "Ich brauche einen Inhalt in einer anderen Form",
                    hint: "Zum Beispiel in Leichter Sprache."
                ),
                .init(.somethingElse, "Etwas anderes"),
            ],
            hint: "Wähle alles aus, was zutrifft.",
            error: reasons.isEmpty ? "Wähle aus, warum du dich meldest." : nil
        )
    }
}
