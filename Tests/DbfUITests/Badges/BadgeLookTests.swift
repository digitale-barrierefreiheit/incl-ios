import DbfTestSupport
import SwiftUI
import Testing

@testable import DbfUI

/// People see at a glance what a badge says, and take none of them for a button.
struct BadgeLookTests {
    /// Every kind of badge, with round ends and with corners.
    private static let looks = DbfBadgeType.allCases.flatMap { type in
        [false, true].map { BadgeLook(type: type, isSquare: $0) }
    }

    /// The word is easy to read on its label, wherever the badge stands.
    ///
    /// - Parameters:
    ///   - look: The look of the badge.
    ///   - ground: The surface on which it stands.
    @Test(arguments: looks, Ground.all)
    func makesTheWordEasyToRead(look: BadgeLook, ground: Ground) {
        let label = Ground(
            surface: look.surface(on: ground.surface),
            appearance: ground.appearance
        )
        let palette = look.palette(hasMoreContrast: ground.appearance.hasMoreContrast)
        let colors = SeenColors(of: palette, on: label)
        let contrast = Contrast(of: colors.words, on: colors.ground)
        #expect(contrast.ratio >= ground.appearance.leastContrastOfWords)
    }

    /// Whoever has asked for more contrast sees a line around every label.
    ///
    /// - Parameter look: The look of the badge.
    @Test(arguments: looks)
    func showsWhereTheLabelEnds(look: BadgeLook) {
        #expect(look.palette(hasMoreContrast: true).frame != .clear)
    }

    /// The label of a quiet or an emphasized word has no line, so that it does not look like a button.
    ///
    /// - Parameter type: How much the badge stands out.
    @Test(arguments: [DbfBadgeType.quiet, .emphasis])
    func leavesTheLineOut(type: DbfBadgeType) {
        #expect(BadgeLook(type: type).palette(hasMoreContrast: false).frame == .clear)
    }

    /// Only a frame that is itself the emphasis, and one in the faintest color, are as wide as that of a
    /// control.
    ///
    /// - Parameters:
    ///   - type: How much the badge stands out.
    ///   - width: The width of the frame.
    @Test(arguments: [
        (DbfBadgeType.emphasisInFrame, DbfTokens.Sizes.borderControl),
        (.important, DbfTokens.Sizes.borderControl), (.warning, DbfTokens.Sizes.borderHairline),
        (.quiet, DbfTokens.Sizes.borderHairline),
    ])
    func hasAStrongFrameWhereItCounts(type: DbfBadgeType, width: CGFloat) {
        #expect(BadgeLook(type: type).palette(hasMoreContrast: true).frameWidth == width)
    }

    /// A label has round ends, except at its bar, and an app may give all of them corners.
    ///
    /// In a strong frame it always has corners, or it would look like a toggle button that is off.
    ///
    /// - Parameters:
    ///   - type: How much the badge stands out.
    ///   - ends: The ends that are round, if the app does not ask for corners.
    @Test(arguments: [
        (DbfBadgeType.quiet, Edge.Set.horizontal), (.emphasis, .trailing), (.emphasisInFrame, Edge.Set()),
        (.emphasisFilled, .horizontal), (.warning, .horizontal), (.important, .horizontal),
    ])
    func isRoundWhereNothingStands(type: DbfBadgeType, ends: Edge.Set) {
        #expect(BadgeLook(type: type).roundEnds == ends)
        #expect(BadgeLook(type: type, isSquare: true).roundEnds.isEmpty)
    }

    /// The word stands a little closer to corners than to round ends, but never on the bar.
    ///
    /// - Parameters:
    ///   - look: The look of the badge.
    ///   - before: The room before the word.
    ///   - behind: The room behind the word.
    @Test(arguments: [
        (BadgeLook(type: .quiet), 10, 10), (BadgeLook(type: .quiet, isSquare: true), 8, 8),
        (BadgeLook(type: .emphasisInFrame), 8, 8), (BadgeLook(type: .emphasis, isSquare: true), 10, 8),
    ])
    func leavesRoomBesideTheWord(look: BadgeLook, before: CGFloat, behind: CGFloat) {
        let margins = look.margins(isRoomScarce: false)
        #expect(margins == EdgeInsets(top: 0, leading: before, bottom: 0, trailing: behind))
    }

    /// In a narrow window with large text, the word gets most of this room, so that it stays whole.
    @Test func givesRoomToLongWords() {
        let quiet = BadgeLook(type: .quiet).margins(isRoomScarce: true)
        #expect(quiet == EdgeInsets(top: 0, leading: 4, bottom: 0, trailing: 4))
        let emphasized = BadgeLook(type: .emphasis).margins(isRoomScarce: true)
        #expect(emphasized.leading > DbfTokens.Sizes.borderAccent)
    }

    /// A badge in the color of a notice means the same as this notice.
    @Test func sharesColorsWithNotices() {
        let types = DbfBadgeType.allCases.compactMap(\.notice)
        #expect(Set(types) == Set(DbfNoticeType.allCases))
        for type in DbfBadgeType.allCases {
            guard let notice = type.notice else { continue }
            let palette = BadgeLook(type: type).palette(hasMoreContrast: false)
            #expect(palette.fill == Paint(notice.surface))
            #expect(palette.frame == Paint(notice.accent))
        }
    }

    /// Only the word that a bar stands before is emphasized by it, and only the quiet word is not bold.
    @Test func emphasizesWords() {
        #expect(DbfBadgeType.allCases.filter { BadgeLook(type: $0).hasBar } == [.emphasis])
        #expect(DbfBadgeType.allCases.filter { !BadgeLook(type: $0).isBold } == [.quiet])
    }
}
