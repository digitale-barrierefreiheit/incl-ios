import Testing

@testable import DbfUI

/// The library finds lists whose cards do not fit together.
struct CardCheckTests {
    /// A list of equal cards is right, joined or not.
    @Test func acceptsEqualCards() {
        #expect(CardCheck(kinds: [.link, .link], isJoined: false).misuses.isEmpty)
        #expect(CardCheck(kinds: [.emphasis, .emphasis], isJoined: true).misuses.isEmpty)
    }

    /// A list that mixes cards, or holds too few or too many of them, is wrong.
    ///
    /// - Parameters:
    ///   - kinds: What the cards are for.
    ///   - misuse: What is wrong.
    @Test(
        arguments: [
            ([.plain], Misuse.cardCount),
            (Array(repeating: .link, count: 7), .cardCount),
            ([.plain, .emphasis], .mixedEmphasis),
            ([.plain, .link], .mixedDestinations),
        ] as [([CardKind?], Misuse)]
    )
    func findsMixedCards(kinds: [CardKind?], misuse: Misuse) {
        #expect(CardCheck(kinds: kinds, isJoined: false).misuses == [misuse])
    }

    /// Only dark blue cards form one surface.
    @Test func findsJoinedPlainCards() {
        #expect(CardCheck(kinds: [.plain, .plain], isJoined: true).misuses == [.joinedPlainCards])
    }
}
