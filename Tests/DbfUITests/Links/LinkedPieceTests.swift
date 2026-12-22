import SwiftUI
import Testing

@testable import DbfUI

/// In a running text, the symbol of a link stands right behind its words.
struct LinkedPieceTests {
    /// Writes a sentence with a link.
    ///
    /// - Parameter address: Where the link leads.
    /// - Returns: The sentence.
    /// - Throws: An error if the address is none.
    private func sentence(withLinkTo address: String) throws -> AttributedString {
        let destination = try #require(URL(string: address))
        var link = AttributedString("Satzung")
        link.link = destination
        return AttributedString("Mehr steht in der ") + link + AttributedString(".")
    }

    /// A text is cut before and behind its link, and nothing gets lost.
    ///
    /// - Throws: An error if the address is none.
    @Test func cutsTextsAtLinks() throws {
        let pieces = try sentence(withLinkTo: "https://example.org/satzung").linkedPieces
        #expect(pieces.map { String($0.words.characters) } == ["Mehr steht in der ", "Satzung", "."])
        #expect(pieces.map(\.notes) == [[], [.opensInBrowser], []])
    }

    /// A link that stays on the device has nothing to announce.
    ///
    /// - Throws: An error if the address is none.
    @Test func marksOnlyLinksToTheWeb() throws {
        let pieces = try sentence(withLinkTo: "mailto:kontakt@example.org").linkedPieces
        #expect(pieces.allSatisfy { $0.notes.isEmpty })
    }

    /// Strong words in a link do not cut it.
    ///
    /// - Throws: An error if the address is none.
    @Test func keepsLinksWhole() throws {
        let destination = try #require(URL(string: "https://example.org/satzung"))
        var strongWords = AttributedString("des Vereins")
        strongWords.inlinePresentationIntent = .stronglyEmphasized
        var link = AttributedString("Satzung ") + strongWords
        link.link = destination
        #expect(link.linkedPieces.count == 1)
    }

    /// A text without links stays in one piece.
    @Test func keepsPlainTextsWhole() {
        let pieces = AttributedString("Du brauchst beide Teile.").linkedPieces
        #expect(pieces == [LinkedPiece(words: AttributedString("Du brauchst beide Teile."), notes: [])])
    }
}
