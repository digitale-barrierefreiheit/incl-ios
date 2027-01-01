import Testing

@testable import DbfUI

/// A choice in a list does what people expect of the check marks there.
struct ChosenValuesTests {
    /// Where several options can be chosen, each goes on and off by itself.
    @Test func turnsEachOfSeveralOnAndOff() {
        var languages: Set = ["da"]
        languages.choose("en", isSingle: false)
        #expect(languages == ["da", "en"])
        languages.choose("da", isSingle: false)
        #expect(languages == ["en"])
    }

    /// Where only one can be chosen, it takes the place of the former one, and stays when people choose it
    /// again.
    @Test func keepsOnlyOne() {
        var languages: Set = ["da"]
        languages.choose("en", isSingle: true)
        languages.choose("en", isSingle: true)
        #expect(languages == ["en"])
    }

    /// The single answer of an app and the set that the list works with say the same.
    @Test func knowsTheOnlyAnswerAsASet() {
        var language: String?
        #expect(language.asSet == [])
        language.asSet = ["en"]
        #expect(language == "en")
        #expect(language.asSet == ["en"])
        language.asSet = []
        #expect(language == nil)
    }
}
