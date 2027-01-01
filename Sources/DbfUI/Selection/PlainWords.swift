import Foundation

/// Words as a search compares them: umlauts, accents and capitals make no difference.
struct PlainWords {
    /// What people write on a keyboard without umlauts.
    private static let lettersForUmlauts = ["ä": "ae", "ö": "oe", "ü": "ue", "ß": "ss"]

    /// The words with nothing but their letters, such as „danisch“.
    private let bare: String

    /// The words with two letters for each umlaut, such as „daenisch“.
    private let spelledOut: String

    /// Prepares words for a comparison.
    ///
    /// - Parameter words: The words as they stand in a list, or as people write them.
    init(_ words: String) {
        let smallWords = words.lowercased()
        bare = Self.withoutMarks(smallWords)
        spelledOut = Self.withoutMarks(
            Self.lettersForUmlauts.reduce(smallWords) { $0.replacing($1.key, with: $1.value) }
        )
    }

    /// Tells whether other words stand anywhere in these ones.
    ///
    /// - Parameter words: The other words.
    /// - Returns: `true` if they do in one of the two spellings.
    func contain(_ words: PlainWords) -> Bool {
        bare.contains(words.bare) || spelledOut.contains(words.spelledOut)
    }

    /// Takes the marks from all letters, such as the accent from an é.
    ///
    /// - Parameter words: The words.
    /// - Returns: The words with nothing but their letters.
    private static func withoutMarks(_ words: String) -> String {
        words.folding(options: .diacriticInsensitive, locale: nil)
    }
}
