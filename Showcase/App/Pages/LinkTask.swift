import DbfUI
import SwiftUI

/// A task with a single field that covers the page, and names its buttons in the bar of the system.
struct LinkTask: View {
    /// The address that somebody writes.
    @Binding var address: String

    /// What is wrong with the address, if anything.
    @State private var error: String?

    /// Whether somebody writes in the field.
    @FocusState private var isWriting: Bool

    /// Closes the task.
    @Environment(\.dismiss) private var dismiss

    /// The title and the field, in which people can write at once, and the buttons above them.
    ///
    /// Between both buttons, the bar has no room for the title.
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DbfTokens.Sizes.space6) {
                    DbfHeading("Link einfügen", level: .h3)
                    field
                }
                .padding(DbfTokens.Sizes.layoutGutterNarrow)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Link einfügen", action: insert)
                }
            }
        }
        .dbfPresentation()
        .onAppear { isWriting = true }
    }

    /// The field for the address.
    private var field: some View {
        DbfTextField(
            "Adresse der Seite",
            text: $address,
            hint: "Zum Beispiel https://w3.org/",
            error: error
        )
        .keyboardType(.URL)
        .focused($isWriting)
    }

    /// Takes the address, or says what is missing and leads back to the field.
    private func insert() {
        error = address.isEmpty ? "Gib die Adresse der Seite ein." : nil
        guard error != nil else { return dismiss() }
        isWriting = true
    }
}
