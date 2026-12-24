import Testing
import UIKit

@testable import DbfUI

/// UIKit tells in which line people write.
@MainActor
struct WrittenTextTests {
    /// The line is the one in which the caret stands, not always the last one.
    ///
    /// - Throws: An error if the text has no such lines.
    @Test func findsTheLine() throws {
        let page = UIScrollView(frame: CGRect(x: 0, y: 0, width: 320, height: 640))
        let input = UITextView(frame: CGRect(x: 20, y: 100, width: 280, height: 200))
        input.text = "Eins\nZwei\nDrei"
        page.addSubview(input)
        let lines = try [0, 5, 10].map { try line(after: $0, in: input, on: page) }
        #expect(lines[0].midY < lines[1].minY)
        #expect(lines[1].midY < lines[2].minY)
        #expect(lines.allSatisfy { input.frame.intersects($0) })
    }

    /// Where the line stands on the page in which people write.
    ///
    /// - Parameters:
    ///   - offset: How many characters stand before the caret.
    ///   - input: The text in a field of the page.
    ///   - page: The page.
    /// - Returns: The place of the line.
    /// - Throws: An error if the text is shorter.
    private func line(after offset: Int, in input: UITextView, on page: UIScrollView) throws -> CGRect {
        let caret = try #require(input.position(from: input.beginningOfDocument, offset: offset))
        input.selectedTextRange = input.textRange(from: caret, to: caret)
        return try #require(WrittenText(input: input).field(in: input.frame, on: page)).line
    }
}
