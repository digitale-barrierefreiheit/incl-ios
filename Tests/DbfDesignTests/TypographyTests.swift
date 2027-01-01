import CoreText
import SwiftUI
import Testing

@testable import DbfDesign

/// Texts are set in Inter as the design system wants it.
struct TypographyTests {
    /// The app finds the font that the library brings along.
    @Test func findsTheFont() {
        let font = InterFont(size: 18, weight: .semibold).platformFont
        #expect((CTFontCopyPostScriptName(font) as String).hasPrefix("InterVariable"))
        #expect(CTFontGetSize(font) == 18)
    }

    /// Bold text on the device makes every text one step stronger, up to the strongest one.
    ///
    /// - Parameters:
    ///   - weight: The weight without the setting.
    ///   - expected: The weight with it.
    @Test(arguments: [
        (InterWeight.regular, InterWeight.semibold), (.semibold, .bold), (.bold, .extrabold),
        (.extrabold, .extrabold),
    ])
    func strengthensLetters(weight: InterWeight, expected: InterWeight) {
        #expect(weight.stronger == expected)
    }

    /// A word that stands out has stronger letters than its neighbors, but is as large as they are.
    @Test func emphasizesWords() {
        let (word, neighbors) = (DbfTextStyle.small.typesetting.emphasized, DbfTextStyle.small.typesetting)
        #expect(word.weight == .semibold)
        #expect(word.narrowSize == neighbors.narrowSize)
    }

    /// Only legal footnotes are smaller than 16 points.
    ///
    /// - Parameter style: The text style.
    @Test(arguments: DbfTextStyle.allCases)
    func keepsTextsLargeEnough(style: DbfTextStyle) {
        let typesetting = style.typesetting
        #expect(typesetting.narrowSize >= (style == .fine ? 15 : 16))
        #expect(typesetting.wideSize >= typesetting.narrowSize)
    }

    /// Headings get larger from level to level, in narrow and in wide windows.
    @Test func ranksHeadings() {
        let headings = [DbfTextStyle.body, .heading4, .heading2, .heading1].map(\.typesetting)
        for (smaller, larger) in zip(headings, headings.dropFirst()) {
            #expect(smaller.narrowSize < larger.narrowSize)
            #expect(smaller.wideSize < larger.wideSize)
        }
    }

    /// The number of a goal is larger than the heading of its page.
    @Test func setsNumbersLargest() {
        let (number, heading) = (Typesetting.figure, DbfTextStyle.heading1.typesetting)
        #expect(number.narrowSize > heading.narrowSize)
        #expect(number.wideSize > heading.wideSize)
        #expect(number.reference == heading.reference)
    }

    /// Headings of two levels that are equally large in narrow windows also grow in the same way.
    ///
    /// Otherwise the lower one would become larger than the higher one.
    @Test func keepsTheRankInLargeText() {
        let (higher, lower) = (DbfTextStyle.heading3.typesetting, DbfTextStyle.heading4.typesetting)
        #expect(higher.narrowSize == lower.narrowSize)
        #expect(higher.reference == lower.reference)
    }

    /// In wide windows, the heading of a page is larger, but only grows as soon as the one in narrow windows
    /// has caught up.
    ///
    /// - Parameters:
    ///   - scale: How many times larger than usual people read.
    ///   - expected: The font size of the heading.
    @Test(arguments: [(0.5, 32), (1, 64), (1.5, 64), (2, 76)])
    func leavesLongWordsTheirRoom(scale: CGFloat, expected: CGFloat) {
        let heading = DbfTextStyle.heading1.typesetting
        let size = heading.sizeInWideWindow(
            narrowSize: heading.narrowSize * scale,
            wideSize: heading.wideSize * scale
        )
        #expect(size == expected)
    }

    /// Running text grows in wide windows as much as in narrow ones.
    ///
    /// - Parameter scale: How many times larger than usual people read.
    @Test(arguments: [0.5, 1, 2])
    func growsRunningTextEverywhere(scale: CGFloat) {
        let size = DbfTokens.Sizes.textSizeBody * scale
        #expect(DbfTextStyle.body.typesetting.sizeInWideWindow(narrowSize: size, wideSize: size) == size)
    }

    /// Lines keep the distance of the design system.
    ///
    /// Where the font brings more by itself, nothing is added.
    @Test func setsLinesApart() {
        #expect(abs(DbfTextStyle.body.typesetting.lineSpacing(at: 100) - 34) < 0.001)
        #expect(DbfTextStyle.heading1.typesetting.lineSpacing(at: 100) == 0)
    }

    /// Several lines need their own height and the room between them, but none below the last one.
    @Test func measuresLines() {
        let typesetting = DbfTextStyle.body.typesetting
        #expect(abs(typesetting.height(ofLines: 1, at: 100) - 121) < 0.001)
        #expect(abs(typesetting.height(ofLines: 5, at: 100) - 741) < 0.001)
    }

    /// Only short labels stand in capital letters.
    @Test func capitalizesKickersOnly() {
        #expect(DbfTextStyle.allCases.filter(\.typesetting.isUppercase) == [.kicker])
    }
}
