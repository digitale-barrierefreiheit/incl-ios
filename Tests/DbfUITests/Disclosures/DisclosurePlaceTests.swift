import DbfDesign
import Testing

@testable import DbfUI

/// A disclosure looks as its place asks for.
struct DisclosurePlaceTests {
    /// Below a text, the title looks like something that answers a tap.
    @Test func colorsATitleBelowATextLikeALink() {
        #expect(DisclosurePlace.text.palette(isTouched: false).title == .link)
        #expect(DisclosurePlace.text.palette(isTouched: true).title == .linkHover)
        #expect(DisclosurePlace.text.titleTraits.isEmpty)
    }

    /// In an accordion, people jump from title to title as from heading to heading.
    ///
    /// - Parameter isTouched: Whether a finger or a pointer is on the title, which changes nothing.
    @Test(arguments: [false, true])
    func makesTitlesInAnAccordionHeadings(isTouched: Bool) {
        #expect(DisclosurePlace.accordion.palette(isTouched: isTouched).title == .heading)
        #expect(DisclosurePlace.accordion.titleTraits == .isHeader)
    }

    /// A tint of the color of links shows which title a finger or a pointer is on.
    ///
    /// - Parameter place: Where the disclosure stands.
    @Test(arguments: [DisclosurePlace.text, .accordion])
    func tintsTheTitleThatIsTouched(place: DisclosurePlace) {
        #expect(place.palette(isTouched: false).fill == .clear)
        #expect(place.palette(isTouched: true).fill == Paint(.link, opacity: DbfTokens.Tint.hover))
    }

    /// Every finger hits the title, and a row in an accordion is a little higher.
    @Test func keepsTargetsLargeEnough() {
        #expect(DisclosurePlace.text.rowHeight == DbfTokens.Sizes.targetIos)
        #expect(DisclosurePlace.accordion.rowHeight > DbfTokens.Sizes.targetIos)
    }

    /// Below a text, a line shows where the content ends.
    ///
    /// In an accordion, the next title does.
    @Test func drawsALineOnlyBelowAText() {
        #expect(DisclosurePlace.text.hasLine)
        #expect(!DisclosurePlace.accordion.hasLine)
    }
}
