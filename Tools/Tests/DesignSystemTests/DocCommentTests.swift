import Testing

@testable import DesignSystem

/// Generated declarations explain themselves.
struct DocCommentTests {
    /// Paragraphs are set apart, and those without words are left out.
    @Test func separatesParagraphs() {
        let comment = DocComment("Links.", nil, "Token `color.role.link`.")
        #expect(
            comment.source(indentation: "  ") == """
                  /// Links.
                  ///
                  /// Token `color.role.link`.

                """
        )
    }

    /// No line is longer than the format of the project allows.
    @Test func breaksLongLines() {
        let comment = DocComment(String(repeating: "word ", count: 100)).source(indentation: "    ")
        #expect(comment.split(separator: "\n").allSatisfy { $0.count <= 110 })
        #expect(comment.split(separator: " ").filter { $0.hasPrefix("word") }.count == 100)
    }
}
