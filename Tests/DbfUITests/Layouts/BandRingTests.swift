import CoreGraphics
import Testing

@testable import DbfUI

/// The ring of the logo shines through an emphasized band only beside the words.
struct BandRingTests {
    /// A band that goes on beside the camera of a phone, up to a width of 1000 points.
    private let besideCamera = BandExtent(onPage: 900, besidePage: 100)

    /// A narrow band has no ring, and neither has one with large text.
    @Test func needsRoom() {
        #expect(BandRing(in: BandExtent(onPage: 767), textScale: 1) == nil)
        #expect(BandRing(in: BandExtent(onPage: 1024), textScale: 2) == nil)
    }

    /// A band that goes on beside the camera of a phone counts up to the edge of the window.
    @Test func countsTheRoomBesideThePage() {
        #expect(BandRing(in: BandExtent(onPage: 700, besidePage: 67), textScale: 1) == nil)
        #expect(BandRing(in: BandExtent(onPage: 700, besidePage: 68), textScale: 1) != nil)
    }

    /// The ring grows with the band up to its largest size.
    ///
    /// - Throws: An error if a band has no ring.
    @Test func growsWithTheBand() throws {
        #expect(try #require(BandRing(in: BandExtent(onPage: 1000), textScale: 1)).size == 420)
        #expect(try #require(BandRing(in: besideCamera, textScale: 1)).size == 420)
        #expect(try #require(BandRing(in: BandExtent(onPage: 2000), textScale: 1)).size == 544)
    }

    /// Words end before the ring.
    ///
    /// Beside the camera of a phone, a part of the ring already lies outside of the page, and in a very wide
    /// band all of it.
    ///
    /// - Throws: An error if a band has no ring.
    @Test func keepsWordsAway() throws {
        #expect(try #require(BandRing(in: BandExtent(onPage: 1000), textScale: 1)).roomBesideWords == 273)
        #expect(try #require(BandRing(in: besideCamera, textScale: 1)).roomBesideWords == 173)
        #expect(try #require(BandRing(in: BandExtent(onPage: 2400), textScale: 1)).roomBesideWords == 0)
    }
}
