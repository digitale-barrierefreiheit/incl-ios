import Testing

@testable import DbfUI

/// A search finds a name however people write it.
struct PlainWordsTests {
    /// Umlauts and capitals make no difference, and neither does a keyboard without umlauts.
    ///
    /// - Parameter written: What people write.
    @Test(arguments: ["dän", "dan", "daen", "DÄN", "da\u{308}n", "nisch"])
    func findsLettersAnywhere(written: String) {
        #expect(PlainWords("Dänisch").contain(PlainWords(written)))
    }

    /// The same applies to „ß“ and to accents.
    ///
    /// - Parameters:
    ///   - name: The name.
    ///   - written: What people write.
    @Test(arguments: [("Weißrussisch", "weiss"), ("Weißrussisch", "weiß"), ("Curaçao", "curacao")])
    func findsLettersWithoutTheirMarks(name: String, written: String) {
        #expect(PlainWords(name).contain(PlainWords(written)))
    }

    /// Other letters make a difference.
    @Test func overlooksOtherWords() {
        #expect(!PlainWords("Dänisch").contain(PlainWords("deu")))
    }
}
