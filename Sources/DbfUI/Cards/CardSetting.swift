import SwiftUI

/// What a list decides for its cards.
struct CardSetting: Equatable {
    /// What applies to a card without a list: the same as in a list on a phone.
    static let alone = CardSetting(within: DbfTokens.Sizes.containerNarrow, isJoined: false)

    /// The distance of the words to the edges of their card, at the default text size.
    let margin: CGFloat

    /// Whether the cards are the parts of one surface.
    ///
    /// They then cast no shadow.
    let isJoined: Bool

    /// Decides for the cards of a list.
    ///
    /// In a narrow list, the words need the room.
    ///
    /// - Parameters:
    ///   - width: The width of the list, as it would be at the default text size.
    ///   - isJoined: Whether the cards are the parts of one surface.
    init(within width: CGFloat, isJoined: Bool) {
        margin =
            switch width {
            case ..<DbfTokens.Sizes.containerNarrowest: DbfTokens.Sizes.space2
            case ..<DbfTokens.Sizes.containerNarrow: DbfTokens.Sizes.space4
            case ..<DbfTokens.Sizes.containerCardsTwo: DbfTokens.Sizes.layoutCardNarrow
            default: DbfTokens.Sizes.layoutCard
            }
        self.isJoined = isJoined
    }
}

/// What a card learns from the list around it.
extension EnvironmentValues {
    /// What the list around a card has decided for it.
    var cardSetting: CardSetting {
        get { self[CardSettingKey.self] }
        set { self[CardSettingKey.self] = newValue }
    }
}

/// Names what a list decides for its cards.
private struct CardSettingKey: PageBoundKey {
    /// Outside of a list, a card stands alone.
    static let defaultValue = CardSetting.alone
}
