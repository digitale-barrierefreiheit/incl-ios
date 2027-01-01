import Foundation

/// What a search leaves of the options in a list.
struct OptionSearch<Value: Hashable> {
    /// All options, in the order of the list.
    let options: [DbfSelectionList<Value>.Option]

    /// Whether people search for anything.
    let isRunning: Bool

    /// The options that fit, or all of them as long as nobody searches.
    let found: [DbfSelectionList<Value>.Option]

    /// Searches the options.
    ///
    /// - Parameters:
    ///   - options: All options, in the order of the list.
    ///   - words: What people have written, with or without spaces around it.
    init(options: [DbfSelectionList<Value>.Option], words: String) {
        let searchedWords = words.trimmingCharacters(in: .whitespacesAndNewlines)
        self.options = options
        isRunning = !searchedWords.isEmpty
        found = isRunning ? options.filter { [plain = PlainWords(searchedWords)] in $0.fits(plain) } : options
    }

    /// Counts the options that people have chosen.
    ///
    /// What an app still knows but no longer offers does not count, because nobody finds it in the list.
    ///
    /// - Parameter chosen: The values of all chosen options.
    /// - Returns: How many of them stand in the list.
    func chosenCount(in chosen: Set<Value>) -> Int {
        options.count { chosen.contains($0.value) }
    }

    /// Finds the chosen options that do not fit, so that nobody loses sight of them.
    ///
    /// - Parameter chosen: The values of all chosen options.
    /// - Returns: The options, in the order of the list.
    func chosenBesides(_ chosen: Set<Value>) -> [DbfSelectionList<Value>.Option] {
        let foundValues = Set(found.map(\.value))
        return options.filter { chosen.contains($0.value) && !foundValues.contains($0.value) }
    }
}

/// How a search finds an option.
extension DbfSelectionList.Option {
    /// Tells whether an option has a name with these words.
    ///
    /// - Parameter words: The words for which people search.
    /// - Returns: `true` if they stand in its name or in one that only the search knows.
    fileprivate func fits(_ words: PlainWords) -> Bool {
        ([name] + synonyms).contains { PlainWords($0).contain(words) }
    }
}
