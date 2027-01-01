import CoreGraphics
import DbfDesign

/// How the check mark and the words of a toggle button or a segment stand beside each other.
///
/// All distances are those at the default text size. The control keeps its width when it switches: while it
/// is off, the room of the check mark goes to both sides.
struct ChoiceComposition {
    /// How large the check mark is where a line leaves room for a single word, compared with others.
    private static let smallScale: CGFloat = 2 / 3

    /// What stands on the control.
    let words: ChoiceWords

    /// Whether the control is on.
    let isOn: Bool

    /// Whether people have asked for more contrast.
    let hasMoreContrast: Bool

    /// How the control stands beside others.
    let arrangement: ChoicePlace.Arrangement

    /// How much room a line leaves for words.
    let room: LineRoom

    /// Whether the control is as wide as its line, so that its words start below those of its neighbors.
    ///
    /// A symbol alone stays as small as it is.
    var fillsLine: Bool {
        switch arrangement {
        case .apart: room == .minimal && !words.isSymbolAlone
        case .row, .toolbar: false
        case .column: true
        }
    }

    /// Whether the check mark has room of its own now.
    ///
    /// Where words start below each other it always has, so that none of them moves.
    var hasRoomForCheckMark: Bool {
        hasCheckMark && (isOn || fillsLine)
    }

    /// The width and the height of the room in which the check mark stands.
    var checkMarkRoom: CGFloat {
        DbfTokens.Sizes.space4 * checkMarkScale
    }

    /// The square on which the check mark is drawn.
    ///
    /// Only the mark in its middle is visible, and that fits into its room.
    var checkMarkSquare: CGFloat {
        DbfTokens.Sizes.controlChoice * checkMarkScale
    }

    /// The room between the check mark and the words.
    var gap: CGFloat {
        room == .minimal ? DbfTokens.Sizes.space1 : DbfTokens.Sizes.space2
    }

    /// The room on both sides.
    ///
    /// A symbol alone has as much of it there as above and below.
    var margin: CGFloat {
        guard !words.isSymbolAlone else { return DbfTokens.Sizes.space2 }
        let isCheckMarkAway = hasCheckMark && !hasRoomForCheckMark
        return isCheckMarkAway ? smallestMargin + (checkMarkRoom + gap) / 2 : smallestMargin
    }

    /// Whether a check mark says that the control is on.
    private var hasCheckMark: Bool {
        words.hasCheckMark(withMoreContrast: hasMoreContrast)
    }

    /// The room between the edge and whatever stands next to it.
    private var smallestMargin: CGFloat {
        switch room {
        case .ample: arrangement == .toolbar ? DbfTokens.Sizes.space1 * 3.5 : DbfTokens.Sizes.space4
        case .scarce: DbfTokens.Sizes.space2
        case .minimal: DbfTokens.Sizes.space1
        }
    }

    /// How large the check mark is compared with others.
    private var checkMarkScale: CGFloat {
        room == .minimal ? Self.smallScale : 1
    }
}
