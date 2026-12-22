import DbfUI
import SwiftUI

/// The questions for somebody who comes to a meeting, with a section for the address.
struct AttendanceFields: View {
    /// What this person has filled in.
    @Binding var attendance: Attendance

    /// The errors of the last check.
    let errors: DbfFormErrors<Attendance.Field>

    /// The field in which the keyboard writes.
    let focus: FocusState<Attendance.Field?>.Binding

    /// The field that VoiceOver reads.
    let voiceOverFocus: AccessibilityFocusState<Attendance.Field?>.Binding

    /// The question about the meeting, and the address below it.
    var body: some View {
        ParticipationQuestion(participation: $attendance.participation, error: errors[.participation])
            .accessibilityFocused(voiceOverFocus, equals: .participation)
            .id(Attendance.Field.participation)
        DbfFormSection("Anschrift (Pflichtangaben)") {
            DbfTextField("Straße und Hausnummer", text: $attendance.street, error: errors[.street])
                .textContentType(.fullStreetAddress)
                .focused(focus, equals: .street)
                .id(Attendance.Field.street)
            DbfTextField(
                "Adresszusatz",
                text: $attendance.addressDetail,
                hint: "Etwa „Hinterhaus“ oder „bei Müller“.",
                isOptional: true
            )
            FederalStateQuestion(federalState: $attendance.federalState, error: errors[.federalState])
                .accessibilityFocused(voiceOverFocus, equals: .federalState)
                .id(Attendance.Field.federalState)
        }
    }
}
