import CoreGraphics
import Testing

@testable import DbfUI

/// The letters of a line make room for a hyphen that would stick out.
struct HyphenRoomTests {
    /// The letters become narrower, until the line and its hyphen are as wide as the room.
    @Test func narrowsLettersForAHyphen() {
        #expect(HyphenRoom.horizontalScale(for: 10, within: 190) == 0.95)
    }

    /// Where nothing sticks out, the letters keep their width.
    @Test func leavesOtherLettersAlone() {
        #expect(HyphenRoom.horizontalScale(for: 0, within: 190) == 1)
    }
}
