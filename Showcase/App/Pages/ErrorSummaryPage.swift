import DbfUI
import SwiftUI

/// A form that has been checked.
struct ErrorSummaryPage: View {
    /// What this person has filled in.
    @State private var registration = Registration()

    /// The errors of the last check.
    @State private var errors = DbfFormErrors<Registration.Field>()

    /// Where the page is scrolled to.
    @State private var position = ScrollPosition(idType: Registration.Field.self)

    /// The field in which the keyboard writes.
    @FocusState private var focusedField: Registration.Field?

    /// The field that VoiceOver reads.
    @AccessibilityFocusState private var voiceOverField: Registration.Field?

    /// The only example that somebody wants to see, if any.
    @Environment(\.requestedExample) private var requestedExample

    /// The form with its errors.
    ///
    /// They appear after it has been sent, but in its picture at once.
    var body: some View {
        ScrollView {
            DbfSection { form }
        }
        .scrollPosition($position)
        .dbfSurface(.page)
        .exhibited(as: "error-summary-form")
        .onAppear { if requestedExample != nil { errors = registration.errors } }
    }

    /// The summary, the questions and the button that sends the answers.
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
            DbfButton("Anmeldung absenden") { errors = registration.errors }
        }
    }
}
