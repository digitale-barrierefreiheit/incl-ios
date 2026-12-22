import SwiftUI

/// Makes a link look like a card.
struct LinkCardStyle: ButtonStyle {
    /// Whether a pointer rests on the card.
    let isUnderPointer: Bool

    /// Draws the card.
    ///
    /// - Parameter configuration: The words of the card, and whether somebody presses it.
    /// - Returns: The card.
    func makeBody(configuration: Configuration) -> some View {
        LinkCardFace(configuration: configuration, isUnderPointer: isUnderPointer)
    }
}

/// What people see of a card that leads to another place, in each of its states.
private struct LinkCardFace: View {
    /// The words of the card, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// Whether a pointer rests on the card.
    let isUnderPointer: Bool

    /// Whether a keyboard has moved the focus to the card.
    @Environment(\.isFocused) private var isFocused

    /// Whether people have asked their device for more contrast.
    @Environment(\.colorSchemeContrast) private var contrast

    /// The words on their surface.
    var body: some View {
        configuration.label
            .modifier(CardSurface(look: .link(attention, hasMoreContrast: contrast == .increased)))
    }

    /// How close somebody is to opening the card.
    private var attention: CardAttention {
        if configuration.isPressed || isFocused { return .held }
        return isUnderPointer ? .pointedAt : .none
    }
}
