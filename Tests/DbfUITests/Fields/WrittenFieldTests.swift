import CoreGraphics
import Testing

@testable import DbfUI

/// People see as much of a field as possible while they write in it.
struct WrittenFieldTests {
    /// A field with five lines, above which there is less room than below them, where a count stands.
    private let field = CGRect(x: 0, y: 100, width: 300, height: 150)

    /// The text in the field.
    private let text = CGRect(x: 10, y: 110, width: 280, height: 100)

    /// The whole field is best.
    @Test func prefersTheWholeField() {
        #expect(parts(whileWritingIn: 2).first == field)
    }

    /// Without room for the whole field, people see the line in which they write and what stands next to it.
    @Test func keepsSomeRoomAroundALine() {
        #expect(parts(whileWritingIn: 2)[1] == CGRect(x: 50, y: 140, width: 2, height: 70))
    }

    /// In the last line, people also see the lower edge of the field and the count.
    @Test func showsTheEndBelowTheLastLine() {
        #expect(parts(whileWritingIn: 4)[1].maxY == field.maxY)
    }

    /// In the first line, people also see the upper edge of the field.
    @Test func showsTheBeginningAboveTheFirstLine() {
        #expect(parts(whileWritingIn: 0)[1].minY == field.minY)
    }

    /// At the very least, people see their line.
    @Test func showsAtLeastTheLine() {
        #expect(parts(whileWritingIn: 2).last == line(2))
    }

    /// What people need to see.
    ///
    /// - Parameter number: How many lines stand above the one in which they write.
    /// - Returns: The parts, the best first.
    private func parts(whileWritingIn number: CGFloat) -> [CGRect] {
        WrittenField(frame: field, text: text, line: line(number)).parts
    }

    /// Where a line stands.
    ///
    /// - Parameter number: How many lines stand above it.
    /// - Returns: The place of the caret in it.
    private func line(_ number: CGFloat) -> CGRect {
        CGRect(x: 50, y: text.minY + 20 * number, width: 2, height: 20)
    }
}
