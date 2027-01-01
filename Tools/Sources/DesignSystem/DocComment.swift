/// A doc comment of a generated declaration.
struct DocComment {
    /// How many characters a line may have.
    private static let lineLength = 110

    /// Where a text names a decision of the association by its number.
    private static var decision: Regex<Substring> { #/ \(D-\d+[^()]*\)|[,;] D-\d+[^()]*(?=\))/# }

    /// Where a text names who has judged something, and on which day.
    private static var judgment: Regex<Substring> { #/ \([^()]*\d{4}-\d{2}-\d{2}\)/# }

    /// The paragraphs of the comment.
    ///
    /// The first one is a short summary.
    let paragraphs: [String]

    /// Creates a comment.
    ///
    /// - Parameter paragraphs: The paragraphs, as they stand in the design system. Those without words are
    ///   left out.
    init(_ paragraphs: String?...) {
        self.paragraphs = paragraphs.compactMap(\.self).map(Self.withoutNotes).filter { !$0.isEmpty }
    }

    /// Leaves out the notes that only the association needs.
    ///
    /// - Parameter paragraph: A paragraph, as it stands in the design system.
    /// - Returns: The paragraph for people who use the library.
    private static func withoutNotes(_ paragraph: String) -> String {
        paragraph.replacing(decision, with: "").replacing(judgment, with: "")
    }

    /// Writes the comment in Swift.
    ///
    /// - Parameter indentation: The blanks before each line.
    /// - Returns: The lines of the comment, each with its line break.
    func source(indentation: String) -> String {
        let marker = indentation + "///"
        return
            paragraphs
            .map { paragraph in lines(of: paragraph, after: marker + " ") }
            .joined(separator: marker + "\n")
    }

    /// Breaks a paragraph into lines.
    ///
    /// - Parameters:
    ///   - paragraph: The paragraph.
    ///   - marker: What each line begins with.
    /// - Returns: The lines, each with its line break.
    private func lines(of paragraph: String, after marker: String) -> String {
        var lines: [String] = []
        for word in paragraph.split(separator: " ") {
            if let line = lines.last, line.count + word.count < Self.lineLength {
                lines[lines.count - 1] = line + " " + word
            } else {
                lines.append(marker + word)
            }
        }
        return lines.map { $0 + "\n" }.joined()
    }
}
