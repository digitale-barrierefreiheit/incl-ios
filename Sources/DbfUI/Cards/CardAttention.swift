/// How close somebody is to opening a card that leads to another place.
enum CardAttention: CaseIterable {
    /// Nobody touches the card.
    case none

    /// A pointer rests on the card.
    case pointedAt

    /// Somebody presses the card.
    case held
}
