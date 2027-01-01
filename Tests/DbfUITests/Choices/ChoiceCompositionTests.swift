import CoreGraphics
import Testing

@testable import DbfUI

/// A toggle button gives its words as much room as they need, and stands still when it switches.
struct ChoiceCompositionTests {
    /// Composes a control with the word „Fett“.
    ///
    /// - Parameters:
    ///   - isOn: Whether the control is on.
    ///   - arrangement: How the control stands beside others.
    ///   - room: The room that a line leaves for words.
    /// - Returns: The parts of the control and their distances.
    private func composition(
        isOn: Bool = false,
        arrangement: ChoicePlace.Arrangement = .apart,
        room: LineRoom = .ample
    ) -> ChoiceComposition {
        ChoiceComposition(
            words: ChoiceWords(title: "Fett"),
            isOn: isOn,
            hasMoreContrast: false,
            arrangement: arrangement,
            room: room
        )
    }

    /// The width of everything beside the words.
    ///
    /// - Parameter composition: The parts of a control.
    /// - Returns: The margins, and the check mark with its distance to the words.
    private func widthBesideWords(in composition: ChoiceComposition) -> CGFloat {
        2 * composition.margin
            + (composition.hasRoomForCheckMark ? composition.checkMarkRoom + composition.gap : 0)
    }

    /// Whatever switches keeps its width.
    ///
    /// - Parameters:
    ///   - arrangement: How the control stands beside others.
    ///   - room: The room that a line leaves for words.
    @Test(arguments: [ChoicePlace.Arrangement.apart, .row, .column], LineRoom.allCases)
    func keepsItsWidth(arrangement: ChoicePlace.Arrangement, room: LineRoom) {
        let isOn = composition(isOn: true, arrangement: arrangement, room: room)
        let isOff = composition(isOn: false, arrangement: arrangement, room: room)
        #expect(abs(widthBesideWords(in: isOn) - widthBesideWords(in: isOff)) < 0.001)
    }

    /// The less room a line has, the closer the words come to the edges.
    @Test func givesItsMarginsToTheWords() {
        let widths = LineRoom.allCases.map { widthBesideWords(in: composition(isOn: true, room: $0)) }
        #expect(widths == widths.sorted(by: >))
        #expect(Set(widths).count == widths.count)
    }

    /// Where a line has room for a single word, a toggle button takes it as a whole, and its words stand
    /// still behind the room of the check mark.
    @Test func takesALineWithMinimalRoom() {
        #expect(composition(room: .minimal).fillsLine)
        #expect(composition(room: .minimal).hasRoomForCheckMark)
        #expect(!composition(room: .scarce).fillsLine)
        #expect(!composition(room: .scarce).hasRoomForCheckMark)
    }

    /// The segments of a column always start below each other, those of a row share the line.
    ///
    /// - Parameter room: The room that a line leaves for words.
    @Test(arguments: LineRoom.allCases)
    func followsItsNeighbors(room: LineRoom) {
        #expect(composition(arrangement: .column, room: room).fillsLine)
        #expect(!composition(arrangement: .row, room: room).fillsLine)
    }

    /// With more contrast, a check mark has its room also where the app leaves it out otherwise.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    @Test(arguments: [true, false])
    func showsHiddenCheckMarksWithMoreContrast(hasMoreContrast: Bool) {
        let hidden = ChoiceComposition(
            words: ChoiceWords(title: "Fett", isCheckMarkHidden: true),
            isOn: true,
            hasMoreContrast: hasMoreContrast,
            arrangement: .apart,
            room: .ample
        )
        #expect(hidden.hasRoomForCheckMark == hasMoreContrast)
    }

    /// A symbol alone has the same small margin on each side, and never takes a whole line.
    @Test func keepsSymbolsSmall() {
        let symbol = ChoiceComposition(
            words: ChoiceWords(title: "Untertitel", icon: .captions, isLabelHidden: true),
            isOn: true,
            hasMoreContrast: false,
            arrangement: .apart,
            room: .minimal
        )
        #expect(widthBesideWords(in: symbol) == 2 * DbfTokens.Sizes.space2)
        #expect(!symbol.fillsLine)
    }
}
