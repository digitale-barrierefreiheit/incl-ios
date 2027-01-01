import DbfUI
import SwiftUI

/// The question which languages somebody knows.
struct LanguageQuestion: View {
    /// The languages that somebody has chosen.
    @Binding var languages: Set<String>

    /// What is wrong with the answer, if anything.
    var error: String?

    /// The question, whose answers stand on a page of their own.
    var body: some View {
        DbfSelectionList(
            "Welche Sprachen kannst du?",
            selection: $languages,
            options: Languages.all,
            searchLabel: "Sprache suchen",
            count: Languages.count,
            hint: "Wähle alle Sprachen aus, die du kannst.",
            error: error
        )
    }
}
