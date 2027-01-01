import SwiftUI
import Testing

@testable import DbfUI

/// Only links and running text lead somewhere, although SwiftUI makes a link out of every address in a text.
@MainActor
struct AddressTests {
    /// An address looks like the other words around it.
    ///
    /// SwiftUI takes words that are put into a text as they are. In the color of links, nobody could read an
    /// address on a filled button.
    ///
    /// - Parameter place: Where the address stands.
    /// - Throws: An error if a view cannot be drawn.
    @Test(arguments: WordPlace.plain)
    func looksLikeOtherWords(in place: WordPlace) throws {
        try expectSameLook(
            place.view("Schreib an info@example.org"),
            place.view("Schreib an \("info@example.org")")
        )
    }

    /// An address looks like the other words also where all of them are underlined.
    ///
    /// SwiftUI draws the line about a point higher there, which nobody notices. The words stay the same.
    ///
    /// - Parameter place: Where the address stands.
    /// - Throws: An error if a view cannot be drawn.
    @Test(arguments: WordPlace.underlined)
    func looksLikeOtherUnderlinedWords(in place: WordPlace) throws {
        let address = try #require(Picture(of: place.view("Schreib an info@example.org")))
        let words = try #require(Picture(of: place.view("Schreib an \("info@example.org")")))
        let difference = try #require(address.heightOfDifference(to: words))
        #expect(difference <= 4)
    }

    /// An address looks like the other words also in texts that VoiceOver says by itself.
    ///
    /// - Throws: An error if a view cannot be drawn.
    @Test func looksLikeOtherWordsInSpokenTexts() throws {
        try expectSameLook(
            BarInWords(label: "Datei an info@example.org", share: 0.5, valueText: "50 Prozent"),
            BarInWords(label: "Datei an \("info@example.org")", share: 0.5, valueText: "50 Prozent")
        )
        try expectSameLook(
            DbfCarouselItem(caption: "Mehr auf https://w3.org/") { Color.clear }.frame(width: 300),
            DbfCarouselItem(caption: "Mehr auf \("https://w3.org/")") { Color.clear }.frame(width: 300)
        )
    }

    /// Expects that nobody can tell two views from each other.
    ///
    /// - Parameters:
    ///   - address: A view with an address that SwiftUI recognizes.
    ///   - words: The same view with the same words, which SwiftUI takes as they are.
    ///   - location: The place in the test that expects it.
    /// - Throws: An error if one of the views cannot be drawn.
    private func expectSameLook(
        _ address: some View,
        _ words: some View,
        at location: SourceLocation = #_sourceLocation
    ) throws {
        let first = try #require(Picture(of: address), sourceLocation: location)
        let second = try #require(Picture(of: words), sourceLocation: location)
        #expect(first.looksLike(second), sourceLocation: location)
    }
}
