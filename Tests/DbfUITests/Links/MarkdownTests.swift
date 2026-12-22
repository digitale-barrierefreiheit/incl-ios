import SwiftUI
import Testing

@testable import DbfUI

/// Links and strong words stand out in a running text.
struct MarkdownTests {
    /// Reads a text with marks.
    ///
    /// - Parameter markdown: The text.
    /// - Returns: The text with blue links and strong words in the font of headlines.
    private func text(_ markdown: String) -> AttributedString {
        AttributedString(running: markdown, linkColor: .blue, strongFont: .headline)
    }

    /// People find a link without telling colors apart.
    ///
    /// - Throws: An error if the text has no link.
    @Test func underlinesLinks() throws {
        let text = text("Mehr steht in der [Satzung](https://example.org/satzung).")
        let link = try #require(text.runs.first { $0.link != nil })
        #expect(String(text[link.range].characters) == "Satzung")
        #expect(link.underlineStyle == .single)
        #expect(link.foregroundColor == .blue)
    }

    /// Strong words get the font of the design system, and the system does not change it.
    ///
    /// - Throws: An error if the text has no strong words.
    @Test func strengthensWords() throws {
        let text = text("Du brauchst **beide** Teile.")
        let strong = try #require(text.runs.first { $0.font != nil })
        #expect(String(text[strong.range].characters) == "beide")
        #expect(strong.font == .headline)
        #expect(strong.inlinePresentationIntent == nil)
    }

    /// Texts without marks stay as they are, line breaks included.
    @Test func keepsPlainTexts() {
        #expect(String(text("Eine Zeile\nund noch eine").characters) == "Eine Zeile\nund noch eine")
    }
}
