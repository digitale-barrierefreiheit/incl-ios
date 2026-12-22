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

    /// Lines keep the distance of the design system.
    ///
    /// Where the font brings more by itself, nothing is added.
    @Test func setsLinesApart() {
        #expect(abs(DbfTextStyle.body.typesetting.lineSpacing(at: 100) - 34) < 0.001)
        #expect(DbfTextStyle.heading1.typesetting.lineSpacing(at: 100) == 0)
    }

    /// Only short labels stand in capital letters.
    @Test func capitalizesKickersOnly() {
        #expect(DbfTextStyle.allCases.filter(\.typesetting.isUppercase) == [.kicker])
    }
}
