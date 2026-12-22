import SwiftUI

/// What a card is for.
///
/// All cards of a list are of the same kind.
enum CardKind {
    /// The card informs.
    case plain

    /// The card leads to another place as a whole.
    case link

    /// The card points something out.
    case emphasis
}

/// What a list learns from each of its cards.
extension ContainerValues {
    /// What a card in a list is for.
    ///
    /// A view that is no card has none.
    @Entry var cardKind: CardKind? = nil
}
