import Testing

@testable import DbfUI

/// People always know how many options there are.
struct OptionCountTests {
    /// Counts languages.
    private let count = OptionCount { $0 == 1 ? "1 Sprache" : "\($0) Sprachen" }

    /// Before a search, the number of all options stands there, and how many are chosen.
    @Test func saysHowManyAreChosen() {
        #expect(count.words(of: 29, chosen: 0) == "29 Sprachen, nichts ausgewählt")
        #expect(count.words(of: 29, chosen: 1) == "29 Sprachen, 1 ausgewählt")
        #expect(count.words(of: 29, chosen: 12) == "29 Sprachen, 12 ausgewählt")
    }

    /// Where only one can be chosen, nobody needs to count.
    @Test func leavesOutWhatIsChosen() {
        #expect(count.words(of: 29, chosen: nil) == "29 Sprachen")
    }

    /// During a search, only what fits counts.
    @Test func saysHowManyAreFound() {
        #expect(count.words(found: 2) == "2 Sprachen gefunden")
        #expect(count.words(found: 1) == "1 Sprache gefunden")
        #expect(count.words(found: 0) == "Nichts gefunden")
    }
}
