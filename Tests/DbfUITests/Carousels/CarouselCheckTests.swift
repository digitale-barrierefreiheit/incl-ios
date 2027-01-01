import Testing

@testable import DbfUI

/// Developers learn what does not belong into a carousel.
struct CarouselCheckTests {
    /// Nobody counts more than seven dots, but a number says where people are.
    ///
    /// - Parameters:
    ///   - count: How many items the carousel has.
    ///   - showsWords: Whether a number stands below them.
    ///   - misuses: What is wrong.
    @Test(arguments: [
        (2, false, [Misuse.carouselCount]), (3, false, []), (7, false, []), (8, false, [.carouselCount]),
        (2, true, [.carouselCount]), (15, true, []), (16, true, [.carouselCount]),
    ])
    func countsPictures(count: Int, showsWords: Bool, misuses: [Misuse]) {
        let check = CarouselCheck(
            itemCount: count,
            kinds: Array(repeating: nil, count: count),
            showsWords: showsWords
        )
        #expect(check.misuses == misuses)
    }

    /// Nobody reads more than seven cards one after the other, whatever stands below them.
    ///
    /// - Parameter showsWords: Whether a number stands below them.
    @Test(arguments: [false, true])
    func wantsFewCards(showsWords: Bool) {
        let checks = [7, 8].map { count in
            CarouselCheck(
                itemCount: count,
                kinds: Array(repeating: .link, count: count),
                showsWords: showsWords
            )
        }
        #expect(checks.map(\.misuses) == [[], [.carouselCount]])
    }

    /// Every item is one view, or VoiceOver would read what another one shows.
    @Test func wantsOneViewForEachItem() {
        let check = CarouselCheck(itemCount: 4, kinds: [nil, nil, nil], showsWords: false)
        #expect(check.misuses == [.carouselContent])
    }

    /// People would have to try out which cards open something.
    @Test func wantsCardsOfTheSameKind() {
        let mixed = CarouselCheck(itemCount: 3, kinds: [.link, .plain, .link], showsWords: false)
        let links = CarouselCheck(itemCount: 3, kinds: [.link, .link, .link], showsWords: false)
        #expect(mixed.misuses == [.mixedDestinations])
        #expect(links.misuses.isEmpty)
    }
}
