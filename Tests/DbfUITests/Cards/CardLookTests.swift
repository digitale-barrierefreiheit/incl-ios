import SwiftUI
import Testing

@testable import DbfUI

/// A card shows whether it is about to open, and stays clear for people who need more contrast.
struct CardLookTests {
    /// Words on a card take the colors of its own surface, also if the list stands on another one.
    @Test func setsTheColorsOfItsWords() {
        #expect(CardLook.plain(hasMoreContrast: false).ground == .page)
        #expect(CardLook.link(.held, hasMoreContrast: false).ground == .page)
        #expect(CardLook.emphasis(isJoined: false, needsFrame: false).ground == .emphasis)
    }

    /// A card that nobody touches looks the same, whether it leads somewhere or not.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked their device for more contrast.
    @Test(arguments: [true, false])
    func staysCalmWhileNobodyTouchesIt(hasMoreContrast: Bool) {
        #expect(
            CardLook.link(.none, hasMoreContrast: hasMoreContrast) == .plain(hasMoreContrast: hasMoreContrast)
        )
    }

    /// A card that is about to open casts a deeper shadow, and its frame takes the color of links.
    ///
    /// - Parameter attention: How close somebody is to opening the card.
    @Test(arguments: [CardAttention.pointedAt, .held])
    func risesBeforeItOpens(attention: CardAttention) {
        let look = CardLook.link(attention, hasMoreContrast: false)
        #expect(look.shadowDepth == 8)
        #expect(look.frame == Paint(.link))
        #expect(look.frameWidth == (attention == .held ? 2 : 1))
    }

    /// With more contrast, the frame is dark already.
    ///
    /// It then grows under a pointer, too.
    @Test func strengthensFramesForMoreContrast() {
        #expect(CardLook.plain(hasMoreContrast: true).frame == Paint(.borderControl))
        #expect(CardLook.link(.pointedAt, hasMoreContrast: true).frameWidth == 2)
    }

    /// Joined cards are the parts of one surface and cast no shadow.
    @Test func joinsCardsWithoutShadow() {
        #expect(CardLook.emphasis(isJoined: true, needsFrame: false).shadowDepth == 0)
        #expect(CardLook.emphasis(isJoined: false, needsFrame: false).shadowDepth == 4)
    }

    /// An emphasis card has a frame only where its dark blue hardly stands out.
    @Test func framesEmphasisOnlyWhereNeeded() {
        #expect(CardLook.emphasis(isJoined: false, needsFrame: false).frame == .clear)
        #expect(CardLook.emphasis(isJoined: false, needsFrame: true).frame == Paint(.borderControl))
    }
}
