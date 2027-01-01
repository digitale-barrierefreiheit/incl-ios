import DbfUI
import SwiftUI

/// Questions with more answers than a menu or a page can hold.
struct SelectionListPage: View {
    /// The languages that somebody knows.
    @State private var languages: Set = ["Deutsch", "Englisch"]

    /// The languages of somebody who has not chosen yet.
    @State private var openLanguages: Set<String> = []

    /// The language in which somebody gives a talk, if they have chosen one.
    @State private var talkLanguage: String?

    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Mehrere Antworten", name: "selection-list", leadsToPages: true) {
                LanguageQuestion(languages: $languages)
            }
            Example("Nach einer Prüfung", name: "selection-list-error", leadsToPages: true) {
                LanguageQuestion(
                    languages: $openLanguages,
                    error: openLanguages.isEmpty ? "Wähle mindestens eine Sprache aus." : nil
                )
            }
            Example("Eine Antwort", name: "selection-list-single", leadsToPages: true) {
                DbfSelectionList(
                    "In welcher Sprache hältst du deinen Vortrag?",
                    selection: $talkLanguage,
                    options: Languages.all,
                    searchLabel: "Sprache suchen",
                    count: Languages.count,
                    hint: "Wähle eine aus."
                )
            }
        }
    }
}
