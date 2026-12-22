import DbfUI
import SwiftUI

/// The questions of the registration.
struct RegistrationFields: View {
    /// What this person has filled in.
    @Binding var registration: Registration

    /// The errors of the last check.
    let errors: DbfFormErrors<Registration.Field>

    /// The field in which the keyboard writes.
    let focus: FocusState<Registration.Field?>.Binding

    /// The field that VoiceOver reads.
    let voiceOverFocus: AccessibilityFocusState<Registration.Field?>.Binding

    /// The field for the address and the question below it.
    var body: some View {
        DbfTextField("E-Mail-Adresse", text: $registration.email, error: errors[.email])
            .textContentType(.emailAddress)
            .keyboardType(.emailAddress)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .focused(focus, equals: .email)
            .id(Registration.Field.email)
        ParticipationQuestion(participation: $registration.participation, error: errors[.participation])
            .accessibilityFocused(voiceOverFocus, equals: .participation)
            .id(Registration.Field.participation)
    }
}
