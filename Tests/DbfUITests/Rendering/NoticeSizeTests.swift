import DbfUI
import SwiftUI
import Testing

/// A notice takes only the room that it needs.
@MainActor
struct NoticeSizeTests {
    /// Without actions, nothing is left where they would stand.
    @Test func leavesNoRoomForMissingActions() {
        let plain = Measured(DbfNotice(.info, title: "Neu") { Text("Text") }).size
        let withActions = Measured(
            DbfNotice(.info, title: "Neu") {
                Text("Text")
            } actions: {
                DbfButton("Ja") {}
            }
        ).size
        #expect(withActions.height - plain.height > DbfTokens.Sizes.targetIos)
    }

    /// A notice that appears after an action is as large as one that is a part of the page.
    @Test func takesNoMoreRoomAfterAnAction() {
        let part = Measured(DbfNotice(.info, title: "Neu") { Text("Text") }).size
        let answer = Measured(DbfNotice(.info, title: "Neu", announcement: .polite) { Text("Text") }).size
        #expect(answer == part)
    }

    /// An error summary without errors takes no room at all.
    @Test func hidesASummaryWithoutErrors() {
        #expect(Measured(EmptySummary()).size.height == 0)
    }
}

/// The summary of a form that has no errors.
private struct EmptySummary: View {
    /// The field in which people write.
    @FocusState private var focusedField: Int?

    /// The field that VoiceOver reads.
    @AccessibilityFocusState private var voiceOverField: Int?

    /// The part of the page that people see.
    @State private var position = ScrollPosition(idType: Int.self)

    /// The summary.
    var body: some View {
        DbfErrorSummary(
            "Deine Anmeldung wurde nicht gesendet.",
            errors: DbfFormErrors(),
            focus: $focusedField,
            voiceOverFocus: $voiceOverField,
            position: $position
        )
    }
}
