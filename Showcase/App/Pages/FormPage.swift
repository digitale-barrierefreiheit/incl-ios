import DbfUI
import SwiftUI

/// A longer form with a section and two buttons.
struct FormPage: View {
    /// What this person has filled in.
    @State private var attendance = Attendance()

    /// The errors of the last check.
    @State private var errors = DbfFormErrors<Attendance.Field>()

    /// Where the page is scrolled to.
    @State private var position = ScrollPosition(idType: Attendance.Field.self)

    /// The field in which the keyboard writes.
    @FocusState private var focusedField: Attendance.Field?

    /// The field that VoiceOver reads.
    @AccessibilityFocusState private var voiceOverField: Attendance.Field?

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Abschnitte und Aktionen", name: "form-sections") { form }
        }
        .scrollPosition($position)
    }

    /// The questions, and what people can do with their answers.
    private var form: some View {
        DbfForm {
            DbfErrorSummary(
                "Deine Anmeldung wurde nicht gesendet.",
                errors: errors,
                focus: $focusedField,
                voiceOverFocus: $voiceOverField,
                position: $position
            )
            AttendanceFields(
                attendance: $attendance,
                errors: errors,
                focus: $focusedField,
                voiceOverFocus: $voiceOverField
            )
            DbfActions {
                DbfButton("Anmeldung absenden") { errors = attendance.errors }
                DbfButton("Entwurf speichern", variant: .secondary) {}
            }
        }
    }
}
