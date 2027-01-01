import UIKit

/// The place of a field in which people write.
extension Place {
    /// Scrolls until people see the whole place above their keyboard, or at least the line in which they
    /// write if there is no room for all of it.
    ///
    /// Nothing moves if they see it already.
    ///
    /// - Parameter isAnimated: Whether people see the page move.
    func comeAboveKeyboard(isAnimated: Bool) {
        guard let mark else { return }
        for page in pages {
            let frame = mark.convert(mark.bounds, to: page)
            let parts = WrittenText(on: page)?.field(in: frame, on: page)?.parts ?? [frame]
            guard let part = RoomAboveKeyboard(of: page).firstFitting(parts) else { continue }
            page.scrollVertically(to: part, isAnimated: isAnimated)
        }
    }
}
