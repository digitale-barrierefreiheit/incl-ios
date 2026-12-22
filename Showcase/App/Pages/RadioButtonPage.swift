import DbfUI
import SwiftUI

/// One of several answers to a question.
struct RadioButtonPage: View {
    /// How this person takes part, if they have chosen already.
    @State private var participation: Participation? = .video

    /// How somebody takes part who has not chosen yet.
    @State private var openParticipation: Participation?

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Eine Antwort", name: "radio-button-group") {
                ParticipationQuestion(participation: $participation)
            }
            Example("Nach einer Prüfung", name: "radio-button-error") {
                ParticipationQuestion(
                    participation: $openParticipation,
                    error: openParticipation == nil
                        ? "Wähle aus, ob du vor Ort oder per Videotelefonie teilnimmst." : nil
                )
            }
        }
    }
}
