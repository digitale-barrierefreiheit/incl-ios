import SwiftUI

/// Puts the words of a notice on a surface in the color of its type, with a bar at the start.
///
/// The surface always covers what is below, so that the words keep their contrast.
struct NoticeSurface: ViewModifier {
    /// What the notice is about.
    let type: DbfNoticeType

    /// Whether the window is narrow or wide.
    @Environment(\.horizontalSizeClass) private var windowWidth

    /// Whether the words need the room of the margins.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Draws the surface, the bar and, for people who have asked for more contrast, a frame.
    ///
    /// - Parameter content: The words, which stay as narrow as lines that are easy to read.
    /// - Returns: The notice, as wide as its place in the layout.
    func body(content: Content) -> some View {
        content
            .dbfTextStyle(.body)
            .takingColors(of: .calm)
            .takingNeededHeight()
            .dbfReadingWidth()
            .frame(maxWidth: .infinity, alignment: .leading)
            .modifier(ScaledMargins(room.margins))
            .padding(.leading, DbfTokens.Sizes.borderAccent)
            .background(.dbf(type.surface), in: Rectangle())
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(.dbf(type.accent))
                    .frame(width: DbfTokens.Sizes.borderAccent)
            }
            .overlay {
                Rectangle().strokeBorder(
                    type.frame(hasMoreContrast: appearance.hasMoreContrast),
                    lineWidth: DbfTokens.Sizes.borderHairline
                )
            }
    }

    /// How much room the words have.
    private var room: NoticeRoom {
        NoticeRoom(windowWidth: windowWidth, isRoomScarce: isRoomScarce)
    }
}
