import DbfUI
import SwiftUI

/// One of many answers to a question.
struct DropdownPage: View {
    /// The federal state in which this person lives, if they have chosen one.
    @State private var federalState: String? = "Nordrhein-Westfalen"

    /// The federal state of somebody who has not chosen yet.
    @State private var openFederalState: String?

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Eine Antwort", name: "dropdown-chosen") {
                FederalStateQuestion(federalState: $federalState)
            }
            Example("Nach einer Prüfung", name: "dropdown-error") {
                FederalStateQuestion(
                    federalState: $openFederalState,
                    error: openFederalState == nil ? "Wähle dein Bundesland aus." : nil
                )
            }
            Example("Nicht verfügbar", name: "dropdown-disabled") {
                FederalStateQuestion(
                    federalState: .constant(nil),
                    hint: """
                        Erst wenn du oben „Ich wohne in Deutschland“ auswählst, kannst du hier dein \
                        Bundesland wählen.
                        """
                )
                .disabled(true)
            }
            Example("Eine Einstellung", name: "dropdown-setting") { ReminderSetting() }
        }
    }
}
