import CoreGraphics
import Testing

@testable import DbfUI

/// A page shows as much of a field above the keyboard as it has room for.
struct RoomAboveKeyboardTests {
    /// A field with several lines.
    private let field = CGRect(x: 0, y: 100, width: 300, height: 160)

    /// The line in which people write.
    private let line = CGRect(x: 50, y: 220, width: 2, height: 20)

    /// The best part comes into view if there is room for it.
    @Test func showsTheBestPart() {
        #expect(shownPart(ofRoom: 160) == field)
    }

    /// If there is no room for it, the next one does.
    @Test func showsTheNextPart() {
        #expect(shownPart(ofRoom: 159) == line)
    }

    /// The part stands above the bar on the keyboard, although the system counts it as room.
    @Test func keepsClearOfTheBar() {
        #expect(shownPart(ofRoom: 200, coveredBy: 40) == CGRect(x: 0, y: 100, width: 300, height: 200))
    }

    /// The bar takes some of the room.
    @Test func countsTheBar() {
        #expect(shownPart(ofRoom: 199, coveredBy: 40) == CGRect(x: 50, y: 220, width: 2, height: 60))
    }

    /// Whatever comes into view stands above the bar, also a part that is higher than the room.
    @Test func addsWhatTheBarCovers() {
        let room = RoomAboveKeyboard(
            frame: CGRect(x: 0, y: 50, width: 320, height: 100),
            bar: CGRect(x: 0, y: 110, width: 320, height: 48)
        )
        #expect(room.withCoveredRoom(field) == CGRect(x: 0, y: 100, width: 300, height: 200))
    }

    /// A bar that does not stand across the end of the room takes nothing from it.
    ///
    /// The system has already counted one that begins at the end. Another one belongs to a small keyboard
    /// that floats over the page.
    ///
    /// - Parameter height: How far above the end of the room the bar begins.
    @Test(arguments: [0, 100])
    func ignoresOtherBars(from height: CGFloat) {
        #expect(shownPart(ofRoom: 200, coveredBy: height) == field)
    }

    /// Without any room, the page stays where the system has scrolled it.
    @Test func showsNothingWithoutRoom() {
        #expect(shownPart(ofRoom: 50, coveredBy: 40) == nil)
    }

    /// Chooses between the field and the line.
    ///
    /// - Parameters:
    ///   - height: The height of the room.
    ///   - overlap: How far above the end of the room the bar on the keyboard begins. Nothing without a bar.
    /// - Returns: What people see.
    private func shownPart(ofRoom height: CGFloat, coveredBy overlap: CGFloat? = nil) -> CGRect? {
        let frame = CGRect(x: 0, y: 50, width: 320, height: height)
        let bar = overlap.map { CGRect(x: 0, y: frame.maxY - $0, width: 320, height: 48) }
        return RoomAboveKeyboard(frame: frame, bar: bar).firstFitting([field, line])
    }
}
