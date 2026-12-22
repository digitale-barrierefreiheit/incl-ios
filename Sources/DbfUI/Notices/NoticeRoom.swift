import SwiftUI

/// How much room the words of a notice have, which decides how far they stay away from its edges.
enum NoticeRoom: CaseIterable {
    /// The room in a wide window, such as on a tablet.
    case ample

    /// The room in a narrow window, such as on a phone.
    case ordinary

    /// The room in a narrow window for people who read large text.
    case scarce

    /// The distances between the words and the edges, the one at the start behind the bar.
    var margins: EdgeInsets {
        switch self {
        case .ample:
            EdgeInsets(
                top: DbfTokens.Sizes.space6,
                leading: DbfTokens.Sizes.space8 - DbfTokens.Sizes.borderAccent,
                bottom: DbfTokens.Sizes.space6,
                trailing: DbfTokens.Sizes.space8
            )
        case .ordinary: Self.margins(beside: DbfTokens.Sizes.space4)
        case .scarce: Self.margins(beside: DbfTokens.Sizes.space2)
        }
    }

    /// The distances where the words need most of the width.
    ///
    /// - Parameter side: The distance at the start and at the end of a line.
    /// - Returns: The distances on all sides.
    private static func margins(beside side: CGFloat) -> EdgeInsets {
        let height = DbfTokens.Sizes.space4 + DbfTokens.Sizes.space1
        return EdgeInsets(top: height, leading: side, bottom: height, trailing: side)
    }
}

/// The room that a notice has on this device.
extension NoticeRoom {
    /// Finds out how much room the words have.
    ///
    /// - Parameters:
    ///   - windowWidth: Whether the window is narrow or wide.
    ///   - isRoomScarce: Whether large text fills a line with a few letters.
    init(windowWidth: UserInterfaceSizeClass?, isRoomScarce: Bool) {
        self =
            if windowWidth == .regular {
                .ample
            } else if isRoomScarce {
                .scarce
            } else {
                .ordinary
            }
    }
}
