import CoreGraphics
import Testing

@testable import DbfUI

/// Long words in a row stay whole, also beside a check mark.
struct MarkedRowTests {
    /// A row 200 points wide with a check mark 20 points wide, and 10 points between it and the words.
    ///
    /// - Parameters:
    ///   - wordWidth: How wide the longest word is. A narrower line breaks it.
    ///   - isRoomScarce: Whether large text fills a line with a few letters.
    /// - Returns: The row.
    private func row(wordWidth: CGFloat, isRoomScarce: Bool) -> MarkedRow {
        MarkedRow(
            width: 200,
            mark: CGSize(width: 20, height: 20),
            gap: 10,
            isRoomScarce: isRoomScarce
        ) { width in
            width < wordWidth ? 80 : 40
        }
    }

    /// The check mark stands at the end of the line, in the middle of the words.
    ///
    /// - Parameter isRoomScarce: Whether large text fills a line with a few letters.
    @Test(arguments: [false, true])
    func setsTheMarkAtTheEnd(isRoomScarce: Bool) {
        let row = row(wordWidth: 170, isRoomScarce: isRoomScarce)
        #expect(row.words == CGRect(x: 0, y: 0, width: 170, height: 40))
        #expect(row.mark == CGRect(x: 180, y: 10, width: 20, height: 20))
        #expect(row.height == 40)
    }

    /// A word that is wider than the room beside the check mark gets the whole line.
    @Test func givesLongWordsTheWholeLine() {
        let row = row(wordWidth: 171, isRoomScarce: true)
        #expect(row.words == CGRect(x: 0, y: 0, width: 200, height: 40))
        #expect(row.mark == CGRect(x: 180, y: 50, width: 20, height: 20))
        #expect(row.height == 70)
    }

    /// Where lines hold several words, the check mark never leaves the end of its line.
    @Test func keepsTheMarkBesideManyWords() {
        let row = row(wordWidth: 171, isRoomScarce: false)
        #expect(row.words == CGRect(x: 0, y: 0, width: 170, height: 80))
        #expect(row.mark.minY == 30)
    }

    /// A mark that is higher than its words makes the row higher.
    @Test func growsWithTheMark() {
        let mark = CGSize(width: 20, height: 60)
        let row = MarkedRow(width: 200, mark: mark, gap: 10, isRoomScarce: false) { _ in 40 }
        #expect(row.words.minY == 10)
        #expect(row.mark.minY == 0)
        #expect(row.height == 60)
    }
}
