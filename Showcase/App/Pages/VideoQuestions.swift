import DbfUI
import SwiftUI

/// Questions about videos, of which the second one is answered at once.
struct VideoQuestions: View {
    /// Whether the answer to the second question is open.
    @State private var showsAudioDescription = true

    /// The questions with their answers.
    var body: some View {
        DbfAccordion {
            DbfDisclosure("Wem helfen Untertitel?") { captions }
            DbfDisclosure("Was ist eine Audiodeskription?", isExpanded: $showsAudioDescription) {
                audioDescription
            }
            DbfDisclosure("Was steht in einem Transkript?") { transcript }
        }
    }

    /// The answer to the first question.
    private var captions: some View {
        Text(
            """
            Untertitel helfen Menschen, die gehörlos oder schwerhörig sind. Sie helfen auch allen, die \
            ein Video ohne Ton ansehen, etwa in der Bahn.
            """
        )
    }

    /// The answer to the second question.
    private var audioDescription: some View {
        Text(
            """
            Eine Stimme beschreibt in den Pausen zwischen den Dialogen, was im Bild zu sehen ist. So \
            bekommen auch blinde Menschen mit, was passiert.
            """
        )
    }

    /// The answer to the third question.
    private var transcript: some View {
        Text(
            """
            Ein Transkript enthält als Text, was im Video gesagt wird und was zu sehen ist. Du liest es \
            in deinem eigenen Tempo.
            """
        )
    }
}
