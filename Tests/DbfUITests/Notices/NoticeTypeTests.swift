import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People recognize the type of a notice by its word and its symbol, not only by its color.
struct NoticeTypeTests {
    /// Every type has its word.
    ///
    /// - Parameters:
    ///   - type: The type.
    ///   - word: The word that names it.
    @Test(arguments: [
        (DbfNoticeType.error, "Fehler"), (.warning, "Achtung"), (.info, "Hinweis"), (.success, "Erledigt"),
        (.important, "Wichtig"),
    ])
    func hasAWord(type: DbfNoticeType, word: String) {
        #expect(type.word == word)
    }

    /// No two types share a symbol.
    @Test func hasASymbolOfItsOwn() {
        #expect(Set(DbfNoticeType.allCases.map(\.icon)).count == DbfNoticeType.allCases.count)
    }

    /// Texts and links are easy to read on every notice, and the bar and the symbol are easy to see.
    ///
    /// - Parameters:
    ///   - type: The type.
    ///   - appearance: Light or dark mode, with or without more contrast.
    @Test(arguments: DbfNoticeType.allCases, Appearance.allCases)
    func isEasyToRead(type: DbfNoticeType, appearance: Appearance) {
        for role in [DbfColorRole.text, .link, .linkHover] {
            let contrast = Contrast(of: role, on: type.surface, surface: .calm, in: appearance)
            #expect(contrast.ratio >= appearance.leastContrastOfWords, "\(role)")
        }
        let accent = Contrast(of: type.accent, on: type.surface, surface: .calm, in: appearance)
        #expect(accent.ratio >= appearance.leastContrastOfShapes)
    }

    /// Whoever has asked for more contrast sees where a notice ends, because its surface is pale.
    ///
    /// - Parameters:
    ///   - type: The type.
    ///   - ground: The surface on which the notice stands.
    @Test(arguments: DbfNoticeType.allCases, Ground.all.filter { $0.surface != .emphasis })
    func showsWhereItEnds(type: DbfNoticeType, ground: Ground) {
        let frame = type.frame(hasMoreContrast: ground.appearance.hasMoreContrast)
        #expect((frame != .clear) == ground.appearance.hasMoreContrast)
        guard frame != .clear else { return }
        let contrast = Contrast(of: ground.color(of: frame.role), on: ground.color(of: .background))
        #expect(contrast.ratio >= ground.appearance.leastContrastOfShapes)
    }

    /// Words get less room to the edges the larger the text and the narrower the window is.
    @Test func leavesRoomForWords() {
        let sides = [
            NoticeRoom(windowWidth: .regular, isRoomScarce: false),
            NoticeRoom(windowWidth: .compact, isRoomScarce: false),
            NoticeRoom(windowWidth: .compact, isRoomScarce: true),
        ].map(\.margins.trailing)
        #expect(sides == [32, 16, 8])
    }

    /// In a wide window, words are as far from the bar at the start as from the end.
    @Test func balancesWideNotices() {
        let margins = NoticeRoom.ample.margins
        #expect(margins.leading + DbfTokens.Sizes.borderAccent == margins.trailing)
    }
}
