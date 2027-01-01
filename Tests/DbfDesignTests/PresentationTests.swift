import SwiftUI
import Testing

@testable import DbfDesign

/// A popover is as high as what stands in it.
struct PresentationTests {
    /// The content has the room that it needs, and so have the bars above and below it.
    @Test func hasRoomForContentAndBars() {
        let geometry = ScrollGeometry(
            contentOffset: CGPoint(x: 0, y: -56),
            contentSize: CGSize(width: 432, height: 145),
            contentInsets: EdgeInsets(top: 56, leading: 0, bottom: 8, trailing: 0),
            containerSize: CGSize(width: 432, height: 100)
        )
        #expect(geometry.neededHeight == 209)
    }
}
