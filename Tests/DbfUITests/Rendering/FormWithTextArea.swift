import Observation
import SwiftUI

@testable import DbfUI

/// What people write in a form.
@MainActor
@Observable
final class WrittenForm {
    /// A name.
    var name = "Kim"

    /// A message with a character too many.
    var message = "Eins-Zwei"

    /// The number of a member, which nobody can change.
    var number = "4711"

    /// What the association has noted, which nobody can change either.
    var note = "Seit 2024 dabei"

    /// An address.
    var mail = "kim@example.org"

    /// Whether the app has sent the form.
    var isSent = false
}

/// A form with a text area between other fields.
struct FormWithTextArea: View {
    /// What people write.
    @Bindable var form: WrittenForm

    /// The place of the text area.
    let area: Place

    /// The fields, one below the other.
    var body: some View {
        VStack {
            DbfTextField("Name", text: $form.name)
            DbfTextArea("Deine Nachricht", text: $form.message).marked(as: area)
            DbfTextField("Mitgliedsnummer", text: $form.number, hint: "Die Nummer vergibt der Verein.")
                .disabled(true)
            DbfTextArea("Notiz", text: $form.note, hint: "Die Notiz schreibt der Verein.")
                .disabled(true)
            DbfTextField("E-Mail", text: $form.mail)
        }
    }
}

/// A form whose fields stand side by side.
struct FieldsInALine: View {
    /// What people write.
    @Bindable var form: WrittenForm

    /// The place of the text area, which stands in the middle.
    let area: Place

    /// The fields in the order in which people read them.
    var body: some View {
        HStack {
            DbfTextField("E-Mail", text: $form.mail)
            DbfTextArea("Deine Nachricht", text: $form.message).marked(as: area)
            DbfTextField("Name", text: $form.name)
        }
    }
}
