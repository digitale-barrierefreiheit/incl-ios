import DbfUI
import SwiftUI

/// A draft that somebody can delete for good, but only after a question.
struct DraftEditor: View {
    /// The draft.
    @State private var draft = "Schreib zuerst auf, was im Video gesagt wird."

    /// Whether the app asks if the draft should really go.
    @State private var isAsking = false

    /// Whether the draft is gone.
    @State private var isDeleted = false

    /// The draft, and below it the button that opens the dialog of the system.
    ///
    /// The whole question stands in its title. iOS 27 writes a sentence below the title in a gray that is too
    /// pale. The button that deletes is not red, because people have chosen this before.
    var body: some View {
        DbfTextArea("Text", text: $draft)
        DbfButton("Entwurf löschen", variant: .secondary) { isAsking = true }
            .alert("Entwurf löschen? Du kannst ihn nicht zurückholen.", isPresented: $isAsking) {
                Button("Entwurf löschen", action: delete)
                Button("Abbrechen", role: .cancel) {}
            }
        if isDeleted {
            DbfNotice(.success, title: "Dein Entwurf ist gelöscht.", announcement: .polite) {}
        }
    }

    /// Deletes the draft.
    private func delete() {
        draft = ""
        isDeleted = true
    }
}
