import DbfUI
import SwiftUI

/// The question how somebody takes part in a meeting.
struct ParticipationQuestion: View {
    /// The answer, if there is one.
    @Binding var participation: Participation?

    /// What is wrong with the answer, if anything.
    var error: String?

    /// The question and its answers.
    var body: some View {
        DbfRadioGroup(
            "Wie nimmst du an der Mitgliederversammlung teil?",
            selection: $participation,
            options: [
                .init(.onSite, "Vor Ort"),
                .init(
                    .video,
                    "Per Videotelefonie",
                    hint: """
                        Nur Mitglieder dürfen bei dir zusehen und zuhören, außer die Versammlung stimmt zu.
                        """
                ),
            ],
            hint: "Die Satzung gibt dir das Recht, per Videotelefonie teilzunehmen.",
            error: error
        )
    }
}
