import SwiftUI
import Testing

@testable import DbfUI

/// The field of a selection list leads to a page of its own.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct FieldLinkTests {
    /// The system disables a link without a navigation around it, which tells the library to warn developers.
    ///
    /// - Parameter hasNavigation: Whether the link stands in a navigation.
    /// - Throws: An error if the test ends too early, or if the link does not appear.
    @Test(arguments: [true, false])
    func knowsWhetherItLeadsSomewhere(hasNavigation: Bool) async throws {
        let (memory, place) = (Witness<Bool>.Memory(), Place())
        let link = NavigationLink {
            Color.clear
        } label: {
            Witness(of: \.isEnabled, memory: memory)
        }
        let page = OpenPage(
            Group { if hasNavigation { NavigationStack { link } } else { link } }.marked(as: place)
        )
        try await page.waitUntilItRests(with: place)
        #expect(memory.value == hasNavigation)
    }
}
