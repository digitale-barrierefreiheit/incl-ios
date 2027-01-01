import SwiftUI
import Testing

@testable import DbfUI

/// A badge is small, and changes neither the place nor the height of the names around it.
@MainActor
struct BadgeSizeTests {
    /// A row with a badge is as high as every other one.
    ///
    /// - Parameter textSize: The text size that people have chosen.
    @Test(arguments: [DynamicTypeSize.large, .accessibility1, .accessibility5])
    func keepsTheHeightOfRows(textSize: DynamicTypeSize) {
        let name = Text("Tag").dbfTextStyle(.body)
        let row = HStack(alignment: .firstTextBaseline) {
            name
            DbfBadge("Neu", type: .emphasis)
            DbfBadgeCount(3, countLabel: "3 neue")
        }
        let height = Measured(name, within: 1_000, at: textSize).size.height
        #expect(abs(Measured(row, within: 1_000, at: textSize).size.height - height) < 1)
    }

    /// The label reaches a little beyond its words, above and below, and no further with larger text.
    ///
    /// Otherwise it would cover the lines around it.
    ///
    /// - Parameter textSize: The text size that people have chosen.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [DynamicTypeSize.large, .accessibility5])
    func reachesALittleBeyondItsWords(textSize: DynamicTypeSize) throws {
        let badge = DbfBadge("Neu", type: .emphasisFilled).dynamicTypeSize(textSize)
        let size = Measured(badge, at: textSize).size
        let picture = try #require(Picture(of: badge, pixelsPerPoint: 2))
        for edge in [-2.5, size.height + 2] {
            #expect(picture.isDrawn(at: CGPoint(x: size.width / 2, y: edge)))
        }
        for outside in [-4.5, size.height + 4] {
            #expect(!picture.isDrawn(at: CGPoint(x: size.width / 2, y: outside)))
        }
    }

    /// A single digit stands in a circle, and more digits make it wider.
    @Test func drawsACircleAroundADigit() {
        let digits = [3, 8].map { Measured(DbfBadgeCount($0, countLabel: "neue")).size.width }
        #expect(digits.allSatisfy { abs($0 - 26) < 0.5 })
        #expect(Measured(DbfBadgeCount(120, countLabel: "120 neue")).size.width > 36)
    }

    /// Nothing stands behind a name if nothing waits.
    @Test func hidesZero() {
        #expect(Measured(DbfBadgeCount(0, countLabel: "0 neue")).size == .zero)
    }

    /// The usual words stay whole, also with the largest text on a small phone.
    ///
    /// - Parameter word: The word on the label.
    @Test(arguments: ["Neu", "Abgesagt", "Ausgebucht", "Verschoben", "Erledigt"])
    func keepsWordsWhole(word: String) {
        let badge = DbfBadge(LocalizedStringKey(word), type: .emphasis)
            .environment(\.horizontalSizeClass, .compact)
        let oneLine = Measured(badge, within: 1_000, at: .accessibility5).size.height
        #expect(Measured(badge, within: 343, at: .accessibility5).size.height < oneLine * 1.5)
    }
}
