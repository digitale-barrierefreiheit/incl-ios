/// Finds out whether the cards of a list fit together.
struct CardCheck {
    /// How many cards a list may have.
    ///
    /// One card is a link, and more than six are easier to skim in a plain list.
    private static let usefulCount = 2...6

    /// What each view in the list is for.
    ///
    /// A view that is no card has no kind.
    let kinds: [CardKind?]

    /// Whether the cards are the parts of one surface.
    let isJoined: Bool

    /// What is wrong.
    var misuses: [Misuse] {
        Misuse.found([
            .cardCount: !Self.usefulCount.contains(kinds.count),
            .mixedEmphasis: Set(kinds.map { $0 == .emphasis }).count > 1,
            .mixedDestinations: kinds.contains(.link) && kinds.contains(.plain),
            .joinedPlainCards: isJoined && kinds.contains { $0 != .emphasis },
        ])
    }
}
