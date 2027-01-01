import SwiftUI

/// Running text with a link in it.
///
/// ```swift
/// DbfText(markdown: "Die Regeln stehen in der [Satzung (PDF, 388\u{202F}KB)](https://…/satzung.pdf).")
/// ```
///
/// One text holds one link at most, because a keyboard, a voice and a double tap of VoiceOver open only the
/// first one. Links that matter stand alone, as a ``DbfLink``.
///
/// A link to the web carries a symbol, and VoiceOver says that it opens in the browser.
public struct DbfText: View {
    /// The text with the marks of Markdown.
    private let markdown: String

    /// The surroundings, which decide the color of the link.
    @Environment(\.self) private var environment

    /// The font of words that stand out.
    @StyledFont(.label) private var strongFont: Font

    /// Creates a text.
    ///
    /// - Parameter markdown: The text. Markdown marks links and words that stand out.
    public init(markdown: String) {
        self.markdown = markdown
    }

    /// The text in the colors of the surface below it, in lines that are easy to read.
    public var body: some View {
        let text = AttributedString(running: markdown, linkColor: linkColor, strongFont: strongFont)
        let links = text.links
        words(of: text)
            .dbfTextStyle(.body)
            .foregroundStyle(.dbf(.text))
            .tint(linkColor)
            .takingNeededHeight()
            .dbfReadingWidth()
            .modifier(LinkOfWholeText(link: links.first))
            .warnsDevelopers(about: Misuse.found([.severalLinks: links.count > 1]))
    }

    /// Sets the symbols of its links into a text.
    ///
    /// - Parameter text: The text.
    /// - Returns: The text, with symbols behind its links.
    private func words(of text: AttributedString) -> Text {
        text.linkedPieces.map(words).reduce(Text(verbatim: "")) { Text("\($0)\($1)") }
    }

    /// Sets the symbols of a link in its color.
    ///
    /// - Parameter piece: A link, or the words between two links.
    /// - Returns: The piece, and the symbols behind it.
    private func words(of piece: LinkedPiece) -> Text {
        guard !piece.notes.isEmpty else { return Text(piece.words) }
        return Text(piece.words).followed(by: piece.notes).foregroundStyle(linkColor)
    }

    /// The color of links on the surface below the text.
    private var linkColor: Color {
        DbfColorRole.link.resolve(in: environment)
    }
}
