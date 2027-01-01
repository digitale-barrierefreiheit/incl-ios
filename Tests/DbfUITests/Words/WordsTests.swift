import Testing

@testable import DbfUI

/// The components speak German by themselves, as the manual says.
struct WordsTests {
    /// Every word is there.
    @Test func speaksGerman() {
        #expect(Words.loading == "Wird geladen")
        #expect(Words.optional == "(freiwillig)")
        #expect(Words.pleaseChoose == "Bitte wählen")
        #expect(Words.closeKeyboard == "Tastatur schließen")
        #expect(Words.cancel == "Abbrechen")
        #expect(Words.takesLonger == "Das dauert länger als sonst.")
        #expect(Words.alreadyChosen == "Schon ausgewählt:")
        #expect(Words.expanded == "aufgeklappt")
        #expect(Words.collapsed == "zugeklappt")
    }

    /// An error message starts with the word for errors.
    @Test func startsMessagesWithTheirKind() {
        #expect(Words.error("Gib deinen Namen ein.") == "Fehler: Gib deinen Namen ein.")
        #expect(Words.remark("Hinweis", about: "Das Büro ist zu.") == "Hinweis: Das Büro ist zu.")
    }
}
