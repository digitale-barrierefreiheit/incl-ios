import Observation
import SwiftUI
import Testing

@testable import DbfUI

/// A loading sign is gone as soon as everything is there, as if it had never stood on the page.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct LoadingEndTests {
    /// The events that an app loads.
    @Observable
    final class Events {
        /// Whether they still load.
        var areLoading = true

        /// How high the page with them is.
        var height: CGFloat = 0
    }

    /// The sign between two lines.
    private struct Page: View {
        /// The events.
        let events: Events

        /// The lines, with a room of 24 points below and above the sign.
        var body: some View {
            VStack(spacing: 24) {
                Color.clear.frame(height: 1)
                DbfLoading("Die Termine werden geladen.", isLoading: events.areLoading)
                Color.clear.frame(height: 1)
            }
            .onGeometryChange(for: CGFloat.self, of: \.size.height) { events.height = $0 }
        }
    }

    /// The sign takes its room only while people see it, also the next time.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func leavesNoGap() async throws {
        let events = Events()
        let page = OpenPage(Page(events: events))
        for _ in 1...2 {
            events.areLoading = true
            while events.height <= 26 { try await Task.sleep(for: .milliseconds(20)) }
            events.areLoading = false
            while events.height > 26 { try await Task.sleep(for: .milliseconds(20)) }
            #expect(events.height == 26)
        }
        withExtendedLifetime(page) {}
    }
}
