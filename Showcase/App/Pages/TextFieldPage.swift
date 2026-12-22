import DbfUI
import SwiftUI

/// A line of text.
struct TextFieldPage: View {
    /// The address for messages.
    @State private var email = ""

    /// What comes after street and number, such as the back of the house.
    @State private var addressDetail = ""

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Nach einer Prüfung", name: "text-field-error") { emailField }
            Example("Freiwillig", name: "text-field-optional") { addressDetailField }
            Example("Schreibgeschützt", name: "text-field-read-only") { memberNumberField }
            Example("Nicht verfügbar", name: "text-field-disabled") { disabilityField }
        }
    }

    /// A field with an error as long as it is empty.
    private var emailField: some View {
        DbfTextField(
            "E-Mail-Adresse",
            text: $email,
            hint: "Über diese Adresse erreichen wir dich zu deinem Antrag.",
            error: email.isEmpty ? "Gib deine E-Mail-Adresse ein." : nil
        )
        .textContentType(.emailAddress)
        .keyboardType(.emailAddress)
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
    }

    /// A field that may stay empty.
    private var addressDetailField: some View {
        DbfTextField(
            "Adresszusatz",
            text: $addressDetail,
            hint: "Etwa „Hinterhaus“ oder „bei Müller“.",
            isOptional: true
        )
    }

    /// A field that nobody can change.
    private var memberNumberField: some View {
        DbfTextField(
            "Mitgliedsnummer",
            text: .constant("2026-0417"),
            hint: "Die Nummer vergibt der Verein.",
            isReadOnly: true
        )
    }

    /// A field that waits for another answer.
    private var disabilityField: some View {
        DbfTextField(
            "Grad der Behinderung",
            text: .constant(""),
            hint: """
                Erst wenn du oben „Ich habe eine Schwerbehinderung“ auswählst, kannst du hier den \
                Grad eintragen.
                """
        )
        .disabled(true)
    }
}
