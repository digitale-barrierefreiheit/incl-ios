import SwiftUI
import Testing

@testable import DbfUI

/// A bar begins flat and ends round, like the buttons that lead on.
struct BarFillTests {
    /// The room inside the frame.
    private let bounds = CGRect(x: 1, y: 1, width: 200, height: 14)

    /// The fill reaches as far as the share says, from the start of the bar.
    ///
    /// - Parameter share: How much is done.
    @Test(arguments: [0.05, 0.6, 1])
    func reachesAsFarAsItsShare(share: Double) {
        let fill = BarFill(share: share).path(in: bounds).boundingRect
        #expect(abs(fill.minX - bounds.minX) < 0.01)
        #expect(abs(fill.width - bounds.width * share) < 0.01)
        #expect(abs(fill.height - bounds.height) < 0.01)
    }

    /// Only the end is round.
    @Test func endsRound() {
        let fill = BarFill(share: 0.5).path(in: bounds)
        #expect(fill.contains(CGPoint(x: bounds.minX + 0.5, y: bounds.minY + 0.5)))
        #expect(!fill.contains(CGPoint(x: bounds.minX + 99.5, y: bounds.minY + 0.5)))
        #expect(fill.contains(CGPoint(x: bounds.minX + 99.5, y: bounds.midY)))
    }

    /// Nothing is filled before the first part is done.
    @Test func beginsEmpty() {
        #expect(!BarFill(share: 0).path(in: bounds).contains(CGPoint(x: bounds.minX + 0.5, y: bounds.midY)))
    }
}
