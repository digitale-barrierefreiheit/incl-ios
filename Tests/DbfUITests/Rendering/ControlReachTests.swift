import SwiftUI
import Testing

@testable import DbfUI

/// The library knows whether people can reach a control while they wait for its answer.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct ControlReachTests {
    /// People reach a control on the page in front of them, but not behind a question.
    ///
    /// - Throws: An error if the test ends too early, or if the control does not appear.
    @Test func knowsWhatStandsAboveAControl() async throws {
        let control = Place()
        #expect(control.reach == .gone)
        let page = OpenPage(Color.clear.marked(as: control))
        try await page.waitUntilItRests(with: control)
        #expect(control.reach == .open)
        page.openQuestion()
        #expect(control.reach == .covered)
    }
}
