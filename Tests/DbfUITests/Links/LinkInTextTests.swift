import SwiftUI
import Testing

@testable import DbfUI

/// People open the link of a whole text with a keyboard, their voice or VoiceOver.
struct LinkInTextTests {
    /// Where the links lead.
    private let address = URL(string: "https://example.org/satzung")

    /// Writes words as a link.
    ///
    /// - Parameter words: The words.
    /// - Returns: The link.
    private func link(_ words: AttributedString) -> AttributedString {
        var link = words
        link.link = address
        return link
    }

    /// A text knows the words of its link, by which people name it, and where it leads.
    ///
    /// Strong words in the link do not cut it.
    ///
    /// - Throws: An error if the address is none.
    @Test func knowsItsLink() throws {
        var strongWords = AttributedString("Satzung")
        strongWords.inlinePresentationIntent = .stronglyEmphasized
        let text = AttributedString("Mehr steht in der ") + link(strongWords + " des Vereins") + "."
        #expect(try text.links == [LinkInText(words: "Satzung des Vereins", address: #require(address))])
    }

    /// A text without a link has nothing to open.
    @Test func knowsThatItHasNone() {
        #expect(AttributedString("Du brauchst beide Teile.").links.isEmpty)
    }

    /// The first of several links stays the first, because people open this one.
    @Test func keepsTheOrder() {
        let text = link("Satzung") + " und " + link("Beiträge")
        #expect(text.links.map(\.words) == ["Satzung", "Beiträge"])
    }
}
