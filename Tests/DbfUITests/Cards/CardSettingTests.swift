import CoreGraphics
import Testing

@testable import DbfUI

/// A list decides how much room the words of its cards have.
struct CardSettingTests {
    /// Words come closer to the edges in a narrow list.
    ///
    /// - Parameters:
    ///   - width: The width of the list.
    ///   - margin: The distance of the words to the edges.
    @Test(
        arguments: [(159, 8), (160, 16), (319, 16), (320, 24), (607, 24), (608, 32)] as [(CGFloat, CGFloat)]
    )
    func leavesRoomForWords(width: CGFloat, margin: CGFloat) {
        #expect(CardSetting(within: width, isJoined: false).margin == margin)
    }
}
