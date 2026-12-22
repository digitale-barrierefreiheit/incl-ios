import SwiftUI

/// Running texts with marks for links and strong words.
extension AttributedString {
    /// Reads the marks in a running text.
    ///
    /// A text that cannot be read stays as it is.
    ///
    /// - Parameters:
    ///   - markdown: The text with the marks of Markdown.
    ///   - linkColor: The color of links. A line below them shows them to people who cannot tell the colors
    ///     apart.
    ///   - strongFont: The font of words that stand out.
    init(running markdown: String, linkColor: Color, strongFont: Font) {
        let marks = MarkdownParsingOptions(interpretedSyntax: .inlineOnlyPreservingWhitespace)
        self = (try? AttributedString(markdown: markdown, options: marks)) ?? AttributedString(markdown)
        underlineLinks(in: linkColor)
        strengthenWords(with: strongFont)
    }

    /// Draws a line below every link.
    ///
    /// - Parameter color: The color of the words and of the line.
    private mutating func underlineLinks(in color: Color) {
        for run in runs where run.link != nil {
            self[run.range].underlineStyle = .single
            self[run.range].foregroundColor = color
        }
    }

    /// Sets words that stand out in the font of the design system instead of the one that the system would
    /// choose.
    ///
    /// - Parameter font: The font.
    private mutating func strengthenWords(with font: Font) {
        for run in runs where run.inlinePresentationIntent?.contains(.stronglyEmphasized) == true {
            self[run.range].inlinePresentationIntent = nil
            self[run.range].font = font
        }
    }
}
