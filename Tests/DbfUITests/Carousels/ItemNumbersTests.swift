import Testing

@testable import DbfUI

/// A number says where people are, because nobody can count the dots without seeing them.
struct ItemNumbersTests {
    /// The words for the slides of a talk.
    private let numbers = ItemNumbers(itemLabel: "Folie", total: 13)

    /// A single item has its name.
    @Test func namesASingleItem() {
        #expect(numbers.number(of: ItemsInView(front: 6, count: 1, total: 13)) == "Folie 7 von 13")
    }

    /// Several cards only have their numbers, because their name would need another form.
    @Test func countsSeveralItems() {
        #expect(numbers.number(of: ItemsInView(front: 1, count: 3, total: 13)) == "2 bis 4 von 13")
    }

    /// The number of the last items is the longest one, for which the others leave room.
    @Test func knowsItsLongestNumber() {
        #expect(numbers.longest(for: 1) == "Folie 13 von 13")
        #expect(numbers.longest(for: 3) == "11 bis 13 von 13")
    }

    /// After a step, VoiceOver says the number and what the picture shows.
    @Test func introducesAnItem() {
        #expect(numbers.introduction(of: 7, showing: "Zitat") == "Folie 8 von 13: Zitat")
    }
}
