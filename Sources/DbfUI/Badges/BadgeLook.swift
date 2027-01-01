import SwiftUI

/// How a badge with a word looks.
struct BadgeLook: Equatable {
    /// How much the badge stands out.
    let type: DbfBadgeType

    /// Whether the app gives all of its badges corners instead of round ends.
    var isSquare = false

    /// Whether a bar stands before the word.
    var hasBar: Bool { type == .emphasis }

    /// Whether the word is stronger than the name before it.
    var isBold: Bool { type != .quiet }

    /// The ends of the label that are round.
    ///
    /// At a bar it is straight, or the bar would bend with it like a bracket.
    var roundEnds: Edge.Set {
        if hasCorners { [] } else if hasBar { .trailing } else { .horizontal }
    }

    /// Whether the label has corners.
    ///
    /// In a strong frame it always has, because round ends would make it look like a toggle button that is
    /// off.
    private var hasCorners: Bool { isSquare || type == .emphasisInFrame }

    /// Finds the room beside the word.
    ///
    /// - Parameter isRoomScarce: Whether the word needs a part of this room, so that it stays whole.
    /// - Returns: The distances to the edges of the label at the default text size.
    func margins(isRoomScarce: Bool) -> EdgeInsets {
        let wide = DbfTokens.Sizes.space1 * 2.5
        let usual = hasCorners ? DbfTokens.Sizes.space2 : wide
        let end = isRoomScarce ? DbfTokens.Sizes.space1 : usual
        return EdgeInsets(top: 0, leading: hasBar ? wide : end, bottom: 0, trailing: end)
    }

    /// Finds the surface whose colors the word takes.
    ///
    /// A label in the colors of a notice looks the same on a dark band as on a page, and so does its word.
    ///
    /// - Parameter surface: The surface on which the badge stands.
    /// - Returns: This surface, or that of a page.
    func surface(on surface: DbfSurface) -> DbfSurface {
        type.notice == nil ? surface : .page
    }

    /// Finds the colors of the badge.
    ///
    /// The usual label takes a share of the color of its word, so that it fits to every surface.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: The colors of the word, the label and its frame.
    func palette(hasMoreContrast: Bool) -> Palette {
        if let notice = type.notice { return Self.palette(of: notice) }
        let tint = Paint(.text, opacity: DbfTokens.Tint.badge)
        return switch type {
        case .emphasisInFrame: Palette(words: .text, fill: tint, frame: Paint(.text))
        case .emphasisFilled: Palette(words: .background, fill: Paint(.text), frame: Paint(.text))
        default:
            Palette(
                words: .text,
                fill: tint,
                frame: .edge(hasMoreContrast: hasMoreContrast),
                frameWidth: DbfTokens.Sizes.borderHairline
            )
        }
    }

    /// Finds the colors of a badge that means the same as a notice.
    ///
    /// The color for an important message is the faintest one, so its frame is wider.
    ///
    /// - Parameter notice: The type of the notice.
    /// - Returns: The colors of the word, the label and its frame.
    private static func palette(of notice: DbfNoticeType) -> Palette {
        Palette(
            words: .text,
            fill: Paint(notice.surface),
            frame: Paint(notice.accent),
            frameWidth: notice == .important ? DbfTokens.Sizes.borderControl : DbfTokens.Sizes.borderHairline
        )
    }
}
