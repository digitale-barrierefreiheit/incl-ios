import SwiftUI
import Testing

@testable import DbfUI

/// Everybody hits the field and the options of a long list, and no choice moves what stands below it.
@MainActor
struct SelectionListSizeTests {
    /// The languages from which people choose.
    nonisolated private static let languages: [DbfSelectionList<String>.Option] = [
        .init("dan", "Dänisch"), .init("deu", "Deutsch"), .init("ukr", "Ukrainisch"),
    ]

    /// Creates the line above the options.
    ///
    /// - Parameter chosen: How many options people have chosen.
    /// - Returns: The line.
    private func count(chosen: Int) -> some View {
        OptionCountText(
            count: OptionCount { "\($0) Sprachen" },
            search: OptionSearch(options: Self.languages, words: ""),
            chosen: chosen
        )
    }

    /// The field shows every answer in a line of its own.
    @Test func growsWithTheAnswer() {
        let answer = ChosenAnswer(names: [Text("Dänisch"), Text("Deutsch")], symbol: .forward)
        let shorterAnswer = ChosenAnswer(names: [Text("Dänisch")], symbol: .forward)
        #expect(Measured(answer).size.height >= Measured(shorterAnswer).size.height + 24)
    }

    /// A finger needs 44 points, also for an option with a short name.
    ///
    /// - Parameter textSize: The text size that people have chosen.
    @Test(arguments: [DynamicTypeSize.xSmall, .large])
    func hasRowsForAFinger(textSize: DynamicTypeSize) {
        let row = OptionRow(option: Self.languages[0], isChosen: false) {}
        #expect(Measured(row, within: 320, at: textSize).size.height >= DbfTokens.Sizes.targetIos)
    }

    /// A long name stays whole, also with the largest text on the narrowest phone.
    @Test func keepsLongNamesWhole() {
        let row = OptionRow(option: .init("ces", "Tschechisch"), isChosen: true) {}
            .frame(width: 280)
            .environment(\.horizontalSizeClass, .compact)
            .dynamicTypeSize(.accessibility5)
        #expect(SeenWords(in: row, pixelsPerPoint: 3).lettersInLines == [11])
    }

    /// The options stay where they are when somebody chooses the first one.
    ///
    /// - Parameter textSize: The text size that people have chosen.
    @Test(arguments: [DynamicTypeSize.large, .accessibility5])
    func keepsTheRoomOfTheCount(textSize: DynamicTypeSize) {
        let heights = [0, 1, 3].map { Measured(count(chosen: $0), within: 320, at: textSize).size.height }
        #expect(Set(heights).count == 1)
    }
}
