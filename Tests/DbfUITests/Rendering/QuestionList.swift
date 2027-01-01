import Observation
import SwiftUI

@testable import DbfUI

/// An accordion with the questions of an app, which remembers what is open in one of two ways.
struct QuestionList: View {
    /// A question.
    struct Question: Identifiable {
        /// What tells it apart from the others.
        let id: Int

        /// Whether its answer is open.
        var isOpen = false
    }

    /// What the app remembers.
    @MainActor
    @Observable
    final class Model {
        /// All questions from the first to the last.
        var questions = (1...5).map { Question(id: $0) }

        /// The only question whose answer is open, for an app that remembers nothing more.
        var openQuestion: Int?
    }

    /// What the app remembers.
    @Bindable var model: Model

    /// Whether the app remembers only the open question, instead of a value for each of them.
    var remembersOnlyOne = false

    /// The place of the accordion on the page.
    let place: Place

    /// The questions below each other.
    var body: some View {
        ScrollView {
            DbfAccordion {
                ForEach($model.questions) { $question in
                    DbfDisclosure(
                        "Frage \(question.id)",
                        isExpanded: remembersOnlyOne ? isOnlyOne(question.id) : $question.isOpen
                    ) {
                        Text("Antwort")
                    }
                }
            }
            .marked(as: place)
        }
    }

    /// Tells whether a question is the open one, and makes it so.
    ///
    /// - Parameter id: What tells the question apart from the others.
    /// - Returns: Whether its answer is open.
    private func isOnlyOne(_ id: Int) -> Binding<Bool> {
        Binding {
            model.openQuestion == id
        } set: { isOpen in
            model.openQuestion = isOpen ? id : nil
        }
    }
}
