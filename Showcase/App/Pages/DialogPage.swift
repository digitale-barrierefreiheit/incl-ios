import SwiftUI

/// The dialogs of the system: one that asks a question, and one for a small task.
struct DialogPage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Eine Frage", name: "dialog-question") { DraftEditor() }
            Example("Eine kleine Aufgabe", name: "dialog-task") { ArticleWithLink() }
        }
    }
}
