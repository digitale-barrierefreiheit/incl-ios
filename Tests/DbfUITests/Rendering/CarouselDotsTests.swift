import SwiftUI
import Testing

@testable import DbfUI

/// The dots of a carousel show where people are, and lead those with a keyboard to the buttons.
@MainActor
struct CarouselDotsTests {
    /// The row is as long as its line, so that the arrow keys of a keyboard find the buttons above it, which
    /// lie at both edges of a picture.
    @Test func fillsItsLine() {
        let inView = ItemsInView(front: 0, count: 1, total: 5)
        let row = Measured(CarouselDots(inView: inView, number: "Foto 1 von 5", side: 12), within: 600)
        #expect(row.size.width == 600)
        #expect(row.size.height == 12)
    }
}
