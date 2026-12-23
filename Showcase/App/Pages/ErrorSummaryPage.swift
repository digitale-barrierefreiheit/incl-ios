import DbfUI
import SwiftUI

/// A form that has been checked.
struct ErrorSummaryPage: View {
    /// What this person has filled in.
    @State private var registration = Registration()

    /// The errors of the last check.
    @State private var errors = DbfFormErrors<Registration.Field>()

    /// Whether all answers were right when this person sent them.
    @State private var isSent = false

    /// Where the page is scrolled to.
    @State private var position = ScrollPosition(idType: Registration.Field.self)

    /// The field in which the keyboard writes.
    @FocusState private var focusedField: Registration.Field?

    /// The field that VoiceOver reads.
    @AccessibilityFocusState private var voiceOverField: Registration.Field?

    /// Whether the form has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The form with its errors.
    ///
    /// They appear after it has been sent, but in its picture at once.
    var body: some View {
        ScrollView {
            DbfSection { form }.exhibited(as: "error-summary-form")
            EndOfExample()
        }
        .scrollPosition($position)
        .dbfSurface(.page)
        .onAppear { if isExampleAlone { errors = registration.errors } }
    }

    /// The summary, the questions, the button that sends the answers and what people read then.
    private var form: some View {
        DbfForm {
            DbfErrorSummary(
                "Deine Anmeldung wurde nicht gesendet.",
                errors: errors,
                focus: $focusedField,
                voiceOverFocus: $voiceOverField,
                position: $position
            )
            RegistrationFields(
                registration: $registration,
                errors: errors,
                focus: $focusedField,
                voiceOverFocus: $voiceOverField
            )
            DbfButton("Anmeldung absenden") { send() }
            if isSent {
                DbfNotice(.success, title: "Deine Anmeldung wäre jetzt gesendet.", announcement: .polite) {
                    Text("In diesem Beispiel wird nichts gesendet.")
                }
            }
        }
    }

    /// Checks the answers and says what has become of them.
    private func send() {
        errors = registration.errors
        isSent = errors.isEmpty
    }
}
