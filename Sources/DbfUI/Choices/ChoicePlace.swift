import SwiftUI

/// The place of a toggle button or a segment beside others.
struct ChoicePlace: Equatable {
    /// How controls that belong together stand beside each other.
    enum Arrangement {
        /// Each by itself, as wide as its words.
        case apart

        /// Side by side, all equally high.
        case row

        /// In a column, all equally wide, with words that start below each other.
        case column

        /// In a toolbar, all equally high, with a little less room around their words than elsewhere.
        case toolbar
    }

    /// The width of the line that two neighbors share.
    static let divider = DbfTokens.Sizes.borderControl

    /// How the controls stand beside each other.
    var arrangement = Arrangement.apart

    /// Whether nothing stands before the control.
    var isFirst = true

    /// Whether nothing stands behind the control.
    var isLast = true

    /// The ends of the control that are rounded, because no other control follows there.
    var roundedEnds: Edge.Set {
        let isInColumn = arrangement == .column
        let start: Edge.Set = isInColumn ? .top : .leading
        let end: Edge.Set = isInColumn ? .bottom : .trailing
        return (isFirst ? start : []).union(isLast ? end : [])
    }

    /// The smallest size of the control.
    ///
    /// The line that it shares with the next one belongs to both, so it comes on top.
    var smallestSize: CGSize {
        let target = DbfTokens.Sizes.targetIos
        let sharedLine = isLast ? 0 : Self.divider
        return arrangement == .column
            ? CGSize(width: target, height: target + sharedLine)
            : CGSize(width: target + sharedLine, height: target)
    }
}
