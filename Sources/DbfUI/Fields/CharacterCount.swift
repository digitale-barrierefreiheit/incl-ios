/// How many characters are left in a text with a limited length.
///
/// A line break counts as one character, and so does an emoji that is not made of others. Servers count the
/// same way.
struct CharacterCount: Equatable {
    /// How many characters are left.
    ///
    /// Below zero, how many are too many.
    let left: Int

    /// Counts the characters of a text.
    ///
    /// - Parameters:
    ///   - text: What people have written.
    ///   - limit: How many characters the text may have.
    init(of text: String, limit: Int) {
        left = limit - text.unicodeScalars.count
    }

    /// Whether the text is too long.
    var isExceeded: Bool {
        left < 0
    }

    /// The count in words.
    var words: String {
        isExceeded ? Words.charactersTooMany(-left) : Words.charactersLeft(left)
    }
}
