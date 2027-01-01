import UIKit

/// The room that a page has above the keyboard while people write.
struct RoomAboveKeyboard {
    /// The part of the window between the bars of the app and the keyboard, as the system counts it.
    let frame: CGRect

    /// Where the bar on the keyboard stands, or nothing if people see none.
    let bar: CGRect?

    /// How much of its lower end the bar covers.
    ///
    /// From iOS 26 on, the bar floats over the page, and the system counts only a part of its height.
    private var coveredHeight: CGFloat {
        guard let bar, bar.minY < frame.maxY, bar.maxY >= frame.maxY else { return 0 }
        return frame.maxY - bar.minY
    }

    /// Chooses what the page shows.
    ///
    /// - Parameter parts: What people need to see, the best first.
    /// - Returns: The first part for which there is room, together with what the bar covers below it. Nothing
    ///   if there is no room for any of them.
    func firstFitting(_ parts: [CGRect]) -> CGRect? {
        parts.map(withCoveredRoom).first { $0.height <= frame.height }
    }

    /// Adds what the bar covers below a part of the page, so that people see all of the part.
    ///
    /// - Parameter part: What people need to see.
    /// - Returns: The part and the covered room.
    func withCoveredRoom(_ part: CGRect) -> CGRect {
        CGRect(x: part.minX, y: part.minY, width: part.width, height: part.height + coveredHeight)
    }
}

/// The way to the room.
extension RoomAboveKeyboard {
    /// Measures the room of a page.
    ///
    /// - Parameter page: The page.
    @MainActor
    init(of page: UIScrollView) {
        self.init(
            frame: page.convert(page.bounds.inset(by: page.adjustedContentInset), to: nil),
            bar: WrittenText(on: page)?.bar
        )
    }
}
