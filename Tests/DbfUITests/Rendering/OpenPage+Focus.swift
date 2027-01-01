import Testing
import UIKit

@testable import DbfUI

/// The focus, which a test moves.
extension OpenPage {
    /// Tells the app that an element has got the focus, and waits until it has heard of it.
    ///
    /// - Parameters:
    ///   - place: A part of the page.
    ///   - distance: How far below the part the element stands.
    ///   - mover: What has moved the focus.
    /// - Throws: An error if the test ends too early, or if the part is not on the page.
    func focus(_ place: Place, movedBy distance: CGFloat = 0, with mover: FocusMover) async throws {
        let part = try #require(place.mark).frameOnScreen
        NotificationCenter.default.post(mover.news(ofStepTo: part.offsetBy(dx: 0, dy: distance)))
        try await waitUntilItRests(with: place)
    }
}
