import DbfUI
import SwiftUI

/// Questions about videos, of which the second one is answered at once.
///
/// The app remembers which of the last two is open. The first one does so by itself.
struct VideoQuestions: View {
    /// A question that the app may open.
    private enum Question {
        /// What an audio description is.
        case audioDescription

        /// What a transcript contains.
        case transcript
    }

    /// The question that is open, or nothing if it is the first one or none.
    @State private var openQuestion: Question? = .audioDescription

    /// The questions with their answers.
    var body: some View {
        DbfAccordion {
            DbfDisclosure("Wem helfen Untertitel?") { captions }
            DbfDisclosure("Was ist eine Audiodeskription?", isExpanded: isOpen(.audioDescription)) {
                audioDescription
            }
            DbfDisclosure("Was steht in einem Transkript?", isExpanded: isOpen(.transcript)) { transcript }
        }
    }

    /// Tells whether a question is the open one, and makes it so.
    ///
    /// - Parameter question: The question.
    /// - Returns: Whether its answer is open.
    private func isOpen(_ question: Question) -> Binding<Bool> {
        Binding {
            openQuestion == question
        } set: { isOpen in
            openQuestion = isOpen ? question : nil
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
