import Testing

@testable import DbfUI

/// A search leaves only what fits, and nobody loses sight of what they have chosen.
struct OptionSearchTests {
    /// Some languages, of which two have further names.
    private static let options: [DbfSelectionList<String>.Option] = [
        .init("da", "Dänisch"),
        .init("gsg", "Deutsche Gebärdensprache", synonyms: ["DGS"]),
        .init("en", "Englisch"),
        .init("ga", "Irisch", synonyms: ["Gälisch"]),
    ]

    /// Searches for words.
    ///
    /// - Parameter words: The words.
    /// - Returns: The search.
    private func search(for words: String) -> OptionSearch<String> {
        OptionSearch(options: Self.options, words: words)
    }

    /// As long as nobody writes, everything is there.
    ///
    /// - Parameter words: Nothing, or nothing but spaces.
    @Test(arguments: ["", "  "])
    func showsEverythingAtFirst(words: String) {
        #expect(!search(for: words).isRunning)
        #expect(search(for: words).found.map(\.value) == ["da", "gsg", "en", "ga"])
    }

    /// What fits keeps its order.
    @Test func leavesWhatFits() {
        #expect(search(for: "isch").isRunning)
        #expect(search(for: " isch ").found.map(\.value) == ["da", "en", "ga"])
        #expect(search(for: "gebär").found.map(\.value) == ["gsg"])
        #expect(search(for: "xyz").found.isEmpty)
    }

    /// Further names are known only to the search.
    @Test func knowsFurtherNames() {
        #expect(search(for: "dgs").found.map(\.value) == ["gsg"])
        #expect(search(for: "gaelisch").found.map(\.name) == ["Irisch"])
    }

    /// Two names are not one, even if they stand side by side in the memory of the search.
    @Test func searchesEachNameByItself() {
        #expect(search(for: "sprachedgs").found.isEmpty)
        #expect(search(for: "irischgäl").found.isEmpty)
    }

    /// What an app still knows but no longer offers does not count, because nobody finds it in the list.
    @Test func countsOnlyWhatIsInTheList() {
        #expect(search(for: "").chosenCount(in: ["da", "en", "la"]) == 2)
        #expect(search(for: "dän").chosenCount(in: ["da", "en", "la"]) == 2)
        #expect(search(for: "").chosenCount(in: ["la"]) == 0)
    }

    /// What people have chosen and do not see above is named below, in the order of the list.
    @Test func namesWhatElseIsChosen() {
        #expect(search(for: "dän").chosenBesides(["ga", "da", "en"]).map(\.name) == ["Englisch", "Irisch"])
        #expect(search(for: "dän").chosenBesides(["da"]).isEmpty)
        #expect(search(for: "").chosenBesides(["da", "en"]).isEmpty)
    }
}
