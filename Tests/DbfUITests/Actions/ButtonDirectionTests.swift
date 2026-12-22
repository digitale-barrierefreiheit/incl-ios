import SwiftUI
import Testing

@testable import DbfUI

/// A button is round at the end that points where its action leads.
struct ButtonDirectionTests {
    /// Each direction has its rounded ends.
    ///
    /// - Parameters:
    ///   - direction: Where the action leads.
    ///   - ends: The rounded ends.
    @Test(arguments: [
        (DbfButtonDirection.forward, Edge.Set.trailing), (.backward, .leading), (.none, .horizontal),
    ])
    func pointsWhereTheActionLeads(direction: DbfButtonDirection, ends: Edge.Set) {
        #expect(direction.roundedEnds == ends)
    }
}
