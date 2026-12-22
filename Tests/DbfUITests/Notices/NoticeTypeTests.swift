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

    /// Texts and links reach 7 : 1 on every notice, and the bar and the symbol 3 : 1.
    ///
    /// - Parameters:
    ///   - type: The type.
    ///   - colorScheme: Light or dark mode.
    @Test(arguments: DbfNoticeType.allCases, ColorScheme.allCases)
    func isEasyToRead(type: DbfNoticeType, colorScheme: ColorScheme) {
        for role in [DbfColorRole.text, .link, .linkHover] {
            #expect(Contrast(of: role, on: type.surface, surface: .calm, colorScheme: colorScheme).ratio >= 7)
        }
        #expect(
            Contrast(of: type.accent, on: type.surface, surface: .calm, colorScheme: colorScheme).ratio >= 3
        )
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
