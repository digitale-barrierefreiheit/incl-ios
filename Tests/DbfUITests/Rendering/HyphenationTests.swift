import CoreGraphics
import DbfUI
import SwiftUI
import Testing

/// A word in a heading that is too long for a line goes on in the next one after a hyphen.
///
/// Without the help of the library, it would break between any two letters, and in some widths a line or a
/// hyphen would be missing.
@MainActor
struct HyphenationTests {
    /// A long word breaks between its parts: „Behinderten-“, „gleichstellungs-“ and „gesetzes“.
    @Test func breaksLongWordsBetweenTheirParts() {
        let heading = DbfHeading("Behindertengleichstellungsgesetzes", level: .h1)
        #expect(lettersInLines(of: heading, within: 340) == [12, 16, 8])
    }

    /// The heading of a section in a form does the same.
    @Test func breaksLongWordsInForms() {
        let section = DbfFormSection("Behindertengleichstellungsgesetzes") {}
        #expect(lettersInLines(of: section, within: 224) == [12, 16, 8])
    }

    /// Words that fit into a line stay whole, even if a part of them would find room in the line before.
    ///
    /// The heading then looks like any other text, where the system avoids a single word in the last line.
    ///
    /// - Parameter width: The room for the heading.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [280, 320, 362] as [CGFloat])
    func keepsOtherWordsWhole(width: CGFloat) throws {
        let words: LocalizedStringKey = "Barrierefreie PDFs in der Praxis"
        let text = Text(words).dbfTextStyle(.heading2).foregroundStyle(.dbf(.heading))
        let pictures = [AnyView(german(DbfHeading(words, level: .h2))), AnyView(text)].map { view in
            Picture(of: view.frame(width: width, alignment: .leading), pixelsPerPoint: 3)
        }
        #expect(try #require(pictures[0]).looksLike(#require(pictures[1])))
    }

    /// A heading that fits into a line is as large as any other text of its style.
    ///
    /// - Parameters:
    ///   - level: The place of the heading in the outline.
    ///   - style: The text style of this level.
    @Test(arguments: [(AccessibilityHeadingLevel.h1, DbfTextStyle.heading1), (.h4, .heading4)])
    func takesNoMoreRoom(level: AccessibilityHeadingLevel, style: DbfTextStyle) {
        let heading = Measured(DbfHeading("Termine", level: level)).size
        #expect(heading == Measured(Text("Termine").dbfTextStyle(style)).size)
    }

    /// The system draws a heading in exactly the width that the heading has claimed, so the lines have to be
    /// the same there.
    ///
    /// - Parameter width: The room for the heading.
    @Test(arguments: [290, 296, 302.5, 320, 353] as [CGFloat])
    func keepsItsLinesInItsOwnWidth(width: CGFloat) {
        let heading = german(DbfHeading("Barrierefreiheitsstärkungsgesetz", level: .h1))
        let size = Measured(heading, within: width).size
        #expect(Measured(heading, within: size.width).size == size)
    }

    /// Every line stays within its room together with its hyphen, also where the system lets it stick out.
    ///
    /// Behind a whole hyphen, more than half a point of its line stays free.
    ///
    /// - Parameters:
    ///   - width: The room for the heading.
    ///   - direction: The direction in which people read the app.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [196, 200, 204, 208] as [CGFloat], LayoutDirection.allCases)
    func showsWholeLines(width: CGFloat, direction: LayoutDirection) throws {
        let heading = german(DbfHeading("Rechtsschutzversicherungsgesellschaften", level: .h2))
        let line = heading.frame(width: width, alignment: .leading).environment(\.layoutDirection, direction)
        let picture = try #require(Picture(of: line, pixelsPerPoint: 3))
        let height = Measured(heading, within: width).size.height
        #expect(picture.isDrawn(in: CGRect(x: 0, y: 0, width: width, height: height)))
        #expect(!picture.isDrawn(in: CGRect(x: -16, y: 0, width: 15.5, height: height)))
        #expect(!picture.isDrawn(in: CGRect(x: width - 0.5, y: 0, width: 16, height: height)))
    }

    /// Counts the letters in each line of a heading.
    ///
    /// - Parameters:
    ///   - heading: The heading.
    ///   - width: The room for it.
    /// - Returns: The number of letters in each line, together with a hyphen.
    private func lettersInLines(of heading: some View, within width: CGFloat) -> [Int] {
        SeenWords(in: german(heading).frame(width: width), pixelsPerPoint: 3).lettersInLines
    }

    /// Lets a heading stand in an app that speaks German, whatever language the device has.
    ///
    /// - Parameter heading: The heading.
    /// - Returns: The heading in this app.
    private func german(_ heading: some View) -> some View {
        heading.environment(\.locale, Locale(identifier: "de_DE"))
    }
}
