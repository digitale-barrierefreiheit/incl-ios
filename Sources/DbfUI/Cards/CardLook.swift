import SwiftUI

/// The colors, the frame and the shadow of a card in one of its states.
struct CardLook: Equatable {
    /// The color behind the words.
    let surface: DbfColorRole

    /// The color of the frame.
    let frame: Paint

    /// The width of the frame, which grows inward.
    var frameWidth = DbfTokens.Sizes.borderHairline

    /// The color of the shadow.
    var shadow = DbfColorRole.shadow

    /// How far the shadow reaches out below the card.
    var shadowDepth = DbfTokens.Sizes.shadowOffset

    /// The ground that the words see, which decides their colors.
    var ground: DbfSurface {
        surface == .surfaceEmphasis ? .emphasis : .page
    }
}

/// The looks of all kinds of cards.
extension CardLook {
    /// The look of a card that informs.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked their device for more contrast.
    /// - Returns: A raised surface with a thin frame.
    static func plain(hasMoreContrast: Bool) -> CardLook {
        CardLook(surface: .surfaceRaised, frame: Paint(hasMoreContrast ? .borderControl : .border))
    }

    /// The look of a card that leads to another place.
    ///
    /// It rises when it is about to open.
    ///
    /// Under a pointer, the frame grows only if it is dark already, where a new color alone would hardly
    /// show.
    ///
    /// - Parameters:
    ///   - attention: How close somebody is to opening the card.
    ///   - hasMoreContrast: Whether people have asked their device for more contrast.
    /// - Returns: The look of a plain card, or one with a deeper shadow and a frame in the color of links.
    static func link(_ attention: CardAttention, hasMoreContrast: Bool) -> CardLook {
        guard attention != .none else { return plain(hasMoreContrast: hasMoreContrast) }
        return CardLook(
            surface: .surfaceRaised,
            frame: Paint(.link),
            frameWidth: attention == .held || hasMoreContrast
                ? DbfTokens.Sizes.borderControl : DbfTokens.Sizes.borderHairline,
            shadowDepth: DbfTokens.Sizes.shadowOffsetHover
        )
    }

    /// The look of a card that points something out.
    ///
    /// - Parameters:
    ///   - isJoined: Whether the card is a part of one surface with the others.
    ///   - needsFrame: Whether the dark blue hardly stands out from the page, and people have asked for more
    ///     contrast.
    /// - Returns: A dark blue surface.
    static func emphasis(isJoined: Bool, needsFrame: Bool) -> CardLook {
        CardLook(
            surface: .surfaceEmphasis,
            frame: needsFrame ? Paint(.borderControl) : .clear,
            shadow: .emphasisShadow,
            shadowDepth: isJoined ? 0 : DbfTokens.Sizes.shadowOffset
        )
    }
}
