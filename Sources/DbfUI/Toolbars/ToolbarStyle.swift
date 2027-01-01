import SwiftUI

/// How a toolbar looks where it stands: its form, its lines, and how far everything in it stands apart.
struct ToolbarStyle: Equatable {
    /// The form that the app has chosen.
    var look = DbfToolbarLook.separate

    /// What the buttons show.
    var labels = DbfToolbarLabels.both

    /// How much room a line leaves for words.
    var room = LineRoom.ample

    /// How large the person reads.
    var textScale: CGFloat = 1

    /// Whether people have asked for more contrast.
    var hasMoreContrast = false

    /// How wide the toolbar is.
    var width = CGFloat.infinity

    /// Whether the buttons of a group touch and share their lines.
    var isInBlocks: Bool { look == .inBlocks }

    /// Whether a line has so little room that everything beside the words gets smaller.
    var isNarrow: Bool { room != .ample }

    /// Whether the buttons have no lines of their own.
    ///
    /// People who have asked for more contrast see them in every form.
    var hidesLines: Bool { look == .inFrame && !hasMoreContrast }

    /// The color of the toolbar.
    var surface: DbfColorRole { look == .inFrame ? .background : .surfaceCalm }

    /// The width of the line around the toolbar, whose surface alone hardly shows with more contrast.
    var line: CGFloat {
        guard look != .inFrame else { return DbfTokens.Sizes.borderControl }
        return hasMoreContrast ? DbfTokens.Sizes.borderHairline : 0
    }

    /// How much the distances grow with the words.
    ///
    /// Where a line has little room, they leave it to the words.
    var scale: CGFloat { isNarrow ? 1 : textScale }

    /// The room between the edge of the toolbar and its buttons, of which the line around it is a part.
    var margin: CGFloat {
        let usual = hidesLines ? DbfTokens.Sizes.space1 : DbfTokens.Sizes.space3
        return DbfTokens.Sizes.borderControl + (isNarrow ? DbfTokens.Sizes.space2 : usual) * scale
    }

    /// The room between two groups side by side.
    ///
    /// Without lines, nothing but this distance parts them.
    var groupGap: CGFloat {
        guard !isNarrow else { return DbfTokens.Sizes.space6 }
        let isWide = hidesLines && labels != .symbols
        let usual = isInBlocks ? DbfTokens.Sizes.space4 : DbfTokens.Sizes.space6
        return (isWide ? DbfTokens.Sizes.space1 * 10 : usual) * scale
    }

    /// The room between two rows of groups.
    var rowGap: CGFloat {
        guard !isNarrow else { return DbfTokens.Sizes.space6 }
        return (hidesLines ? DbfTokens.Sizes.space3 : DbfTokens.Sizes.space4) * scale
    }

    /// The room between two buttons of a group.
    ///
    /// In a block it is below zero, because each button lies over the line of the one before.
    var buttonGap: CGFloat {
        guard !isInBlocks else { return -DbfTokens.Sizes.borderControl }
        return (hidesLines && !isNarrow ? DbfTokens.Sizes.space1 : DbfTokens.Sizes.space2) * scale
    }

    /// The room above and below the words of a button.
    var roomAboveWords: CGFloat {
        (isNarrow ? DbfTokens.Sizes.space1 : DbfTokens.Sizes.space2) * scale
    }

    /// The room around a segmented button.
    ///
    /// Where the other buttons have no lines, its own would run right beside the frame of the toolbar.
    var segmentMargin: CGSize {
        guard hidesLines else { return .zero }
        return CGSize(width: DbfTokens.Sizes.space2 * scale, height: DbfTokens.Sizes.space1 * scale)
    }

    /// The room around the sentence that says why a button can do nothing.
    ///
    /// It is a little more than on a website, because the popovers of the system have round corners.
    var reasonMargin: CGFloat {
        (isNarrow ? DbfTokens.Sizes.space3 : DbfTokens.Sizes.space4) * scale
    }

    /// The width of the longest line of this sentence, whose popover is never wider than the toolbar.
    var reasonWidth: CGFloat {
        let widest = DbfTokens.Measures.setting * DbfTokens.Sizes.textSizeBody * textScale
        return min(widest, width) - 2 * reasonMargin
    }

    /// The size below which no button shrinks.
    ///
    /// In a block, a finger finds its whole target between the lines.
    var smallestSize: CGSize {
        let side = DbfTokens.Sizes.targetIos + (isInBlocks ? 2 * DbfTokens.Sizes.borderControl : 0)
        return CGSize(width: side, height: side)
    }

    /// How far a symbol without words moves toward the end of its button.
    ///
    /// A round end holds less than a square one. Right in the middle, the symbol would seem pushed toward it.
    ///
    /// - Parameter roundedEnds: The ends of the button that are round.
    /// - Returns: The distance, below zero toward the start.
    func shift(ofSymbolBetween roundedEnds: Edge.Set) -> CGFloat {
        guard !isInBlocks, !hidesLines else { return 0 }
        return switch roundedEnds {
        case .leading: DbfTokens.Sizes.borderHairline
        case .trailing: -DbfTokens.Sizes.borderHairline
        default: 0
        }
    }
}
