import SwiftUI
import Testing

@testable import DbfUI

/// The surface of a control is round where its frame is.
@MainActor
struct ControlSurfaceTests {
    /// The width and the height of the control.
    private static let size: CGFloat = 60

    /// A place in the upper left corner, which a rounded end leaves empty.
    private static let leftCorner = CGPoint(x: 2, y: 2)

    /// A place in the upper right corner, which a rounded end leaves empty.
    private static let rightCorner = CGPoint(x: size - 2, y: 2)

    /// The place in the upper left corner where the frame ends and a second line begins, if both are round.
    private static let joint: CGPoint = {
        let radius = DbfTokens.Sizes.radiusButtonEnd
        let distance = radius - (radius - DbfTokens.Sizes.borderControl) * cos(.pi / 4)
        return CGPoint(x: distance, y: distance)
    }()

    /// A button points to where reading leads, in German as in Arabic.
    ///
    /// - Parameter direction: The direction in which people read.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [LayoutDirection.leftToRight, .rightToLeft])
    func pointsWhereReadingLeads(direction: LayoutDirection) throws {
        let surface = ControlSurface(
            palette: DbfButtonVariant.primary.palette(isTouched: false, hasMoreContrast: false),
            shape: RoundedEnds(.trailing),
            smallestSize: CGSize(width: Self.size, height: Self.size)
        )
        let button = Color.clear.modifier(surface).frame(width: Self.size, height: Self.size)
        let picture = try #require(Picture(of: button.environment(\.layoutDirection, direction)))
        #expect(picture.isDrawn(at: Self.leftCorner) == (direction == .leftToRight))
        #expect(picture.isDrawn(at: Self.rightCorner) == (direction == .rightToLeft))
    }

    /// No gap shines through between the frame and the second line, also where both are round.
    ///
    /// - Throws: An error if there is no picture.
    @Test func joinsBothLines() throws {
        let surface = ControlSurface(
            palette: ControlPalette(words: .text, frame: Paint(.text), innerLine: Paint(.text)),
            shape: RoundedEnds(.horizontal),
            smallestSize: CGSize(width: 2 * Self.size, height: Self.size)
        )
        let control = Color.clear.modifier(surface).frame(width: 2 * Self.size, height: Self.size)
        let picture = try #require(Picture(of: control))
        #expect(picture.opacity(at: Self.joint) == 1)
    }
}
