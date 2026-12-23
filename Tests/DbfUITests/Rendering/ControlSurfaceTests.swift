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

    /// A button points to where reading leads, in German as in Arabic.
    ///
    /// - Parameter direction: The direction in which people read.
    /// - Throws: An error if there is no picture.
    @Test(arguments: [LayoutDirection.leftToRight, .rightToLeft])
    func pointsWhereReadingLeads(direction: LayoutDirection) throws {
        let surface = ControlSurface(
            palette: DbfButtonVariant.primary.palette(isTouched: false),
            shape: RoundedEnds(.trailing),
            smallestSize: CGSize(width: Self.size, height: Self.size)
        )
        let button = Color.clear.modifier(surface).frame(width: Self.size, height: Self.size)
        let picture = try #require(Picture(of: button.environment(\.layoutDirection, direction)))
        #expect(picture.isDrawn(at: Self.leftCorner) == (direction == .leftToRight))
        #expect(picture.isDrawn(at: Self.rightCorner) == (direction == .rightToLeft))
    }
}
