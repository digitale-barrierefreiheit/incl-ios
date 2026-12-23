import CoreGraphics
import Testing

@testable import DbfUI

/// The ring of the logo shines through an emphasized band only beside the words.
struct BandRingTests {
    /// A narrow band has no ring, and neither has one with large text.
    @Test func needsRoom() {
        #expect(BandRing(bandWidth: 767, textScale: 1) == nil)
        #expect(BandRing(bandWidth: 1024, textScale: 2) == nil)
    }

    /// The ring grows with the band up to its largest size.
    ///
    /// - Throws: An error if a band has no ring.
    @Test func growsWithTheBand() throws {
        #expect(try #require(BandRing(bandWidth: 1000, textScale: 1)).size == 420)
        #expect(try #require(BandRing(bandWidth: 2000, textScale: 1)).size == 544)
    }

    /// Words end before the ring.
    ///
    /// In a very wide band, the ring already lies outside of the page.
    ///
    /// - Throws: An error if a band has no ring.
    @Test func keepsWordsAway() throws {
        #expect(try #require(BandRing(bandWidth: 1000, textScale: 1)).roomBesideWords == 273)
        #expect(try #require(BandRing(bandWidth: 2400, textScale: 1)).roomBesideWords == 0)
    }
}
