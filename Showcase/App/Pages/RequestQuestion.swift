import DbfUI
import SwiftUI

/// A question of which one answer comes too late.
struct RequestQuestion: View {
    /// What members can ask for.
    private enum Request {
        /// To join from home.
        case video

        /// To talk about something else, too.
        case agenda
    }

    /// What this person asks for.
    @State private var requests: Set<Request> = [.video]

    /// The question and its answers.
    var body: some View {
        DbfCheckboxGroup(
            "Was beantragst du für die Mitgliederversammlung?",
            selection: $requests,
            options: [
                .init(.video, "Teilnahme per Videotelefonie"),
                .init(
                    .agenda,
                    "Ergänzung der Tagesordnung",
                    hint: """
                        Eine Ergänzung der Tagesordnung kannst du nur bis eine Woche vor der Versammlung \
                        beantragen.
                        """,
                    isDisabled: true
                ),
            ],
            isOptional: true
        )
    }
}
