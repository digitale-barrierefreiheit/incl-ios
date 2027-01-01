import SwiftUI
import Testing

@testable import DbfUI

/// Signs, bars and goals take only the room that they need, and keep their words whole.
@MainActor
struct ProgressSizeTests {
    /// A goal whose longest word has 18 letters.
    private let goal = DbfGoal(
        reached: 4_300,
        target: 5_000,
        value: "4.300\u{202F}€",
        label: "von 5.000\u{202F}€ für die Rampe am Nachbarschaftshaus",
        showsRing: true
    )

    /// As long as nothing loads, there is not even a gap in the place of the sign.
    @Test func leavesNoGap() {
        let line = Color.clear.frame(width: 1, height: 1)
        let column = VStack(spacing: 24) {
            line
            DbfLoading("Die Termine werden geladen.", isLoading: false)
            line
        }
        #expect(Measured(column).size.height == 26)
    }

    /// The end of a bar is not far away from its words, also in a wide window.
    @Test func keepsBarsShort() {
        let bar = DbfProgress("Protokoll.pdf", isRunning: true, value: 1, total: 2, valueText: "1 von 2") {}
        #expect(Measured(bar, within: 1_000).size.width == 432)
        #expect(Measured(bar, within: 280).size.width == 280)
    }

    /// The words stand beside the ring as long as the longest one has room there, and otherwise below it.
    ///
    /// - Parameters:
    ///   - width: The room for the goal.
    ///   - standsBeside: Whether the words stand beside the ring.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [(343.0, true), (230.0, false)])
    func keepsWordsWholeBesideTheRing(width: CGFloat, standsBeside: Bool) throws {
        let page = goal.frame(width: width).environment(\.horizontalSizeClass, .compact)
        let picture = try #require(Picture(of: page))
        let besideTheRing = CGRect(x: 94, y: 2, width: 70, height: 66)
        #expect(picture.isDrawn(in: besideTheRing) == standsBeside)
    }

    /// The number stays in one line, also with the largest text on a small phone.
    ///
    /// - Parameter value: The number with its unit, behind a space that may break or one that never does.
    @Test(arguments: ["125.000\u{202F}€", "125.000 €"])
    func keepsTheNumberWhole(value: String) {
        let number = GoalWords(value: value, label: "") {}.environment(\.horizontalSizeClass, .compact)
        let height = Measured(number, within: 1_000, at: .accessibility5).size.height
        #expect(Measured(number, within: 280, at: .accessibility5).size.height <= height)
    }

    /// Only a unit that is a word of its own may stand in a second line.
    ///
    /// - Parameters:
    ///   - value: The number with its unit.
    ///   - lines: How many lines it gets.
    @Test(arguments: [("4.300 €", 1), ("4.300", 1), ("20 MB", 1), ("27 Mitglieder", 2)])
    func keepsUnitsWithTheirNumbers(value: String, lines: Int) {
        #expect(GoalWords(value: value, label: "") {}.lines == lines)
    }
}
