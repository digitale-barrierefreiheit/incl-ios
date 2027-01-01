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

    /// The numbers of decisions say nothing to people who use the library.
    @Test func leavesOutDecisions() {
        let comment = DocComment(
            "The ring (D-021), a switch (D-081, proposed) and links (13.7 : 1; D-077) (`link`)."
        )
        #expect(comment.paragraphs == ["The ring, a switch and links (13.7 : 1) (`link`)."])
    }

    /// Who has judged something, and when, says nothing to them either.
    @Test func leavesOutJudgments() {
        let comment = DocComment("It looked like a plate (somebody, 2026-12-19). It is 2 px (4 px) wide.")
        #expect(comment.paragraphs == ["It looked like a plate. It is 2 px (4 px) wide."])
    }

    /// No line is longer than the format of the project allows.
    @Test func breaksLongLines() {
        let comment = DocComment(String(repeating: "word ", count: 100)).source(indentation: "    ")
        #expect(comment.split(separator: "\n").allSatisfy { $0.count <= 110 })
        #expect(comment.split(separator: " ").filter { $0.hasPrefix("word") }.count == 100)
    }
}
