import Testing

@testable import DbfUI

/// People learn how much they may still write.
struct CharacterCountTests {
    /// The count says how many characters are left or too many.
    ///
    /// - Parameters:
    ///   - text: What people have written.
    ///   - words: The count in words.
    @Test(arguments: [
        ("", "Noch 5 Zeichen"), ("Hallo", "Noch 0 Zeichen"), ("Hallo!", "1 Zeichen zu viel"),
    ])
    func countsDown(text: String, words: String) {
        #expect(CharacterCount(of: text, limit: 5).words == words)
    }

    /// Letters with accents, line breaks and simple emojis count once, as on the server.
    ///
    /// - Parameters:
    ///   - text: What people have written.
    ///   - count: The number of characters.
    @Test(arguments: [("Übung", 5), ("a\nb", 3), ("👍", 1)])
    func countsLikeTheServer(text: String, count: Int) {
        #expect(CharacterCount(of: text, limit: 10).left == 10 - count)
    }

    /// A text is too long only if characters are too many.
    @Test func knowsWhenATextIsTooLong() {
        #expect(!CharacterCount(of: "Hallo", limit: 5).isExceeded)
        #expect(CharacterCount(of: "Hallo!", limit: 5).isExceeded)
    }
}
