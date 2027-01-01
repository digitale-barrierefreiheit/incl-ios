import Observation
import SwiftUI
import Testing

@testable import DbfUI

/// People hear once what an action has changed.
@MainActor
struct ToolbarNewsTests {
    /// What an app wants to say.
    @Observable
    @MainActor
    final class News {
        /// The sentence, until people have heard it.
        var sentence: String? = "„Fett“ ist wieder ausgeschaltet."
    }

    /// The toolbar takes the sentence back as soon as it has said it, so that it can say the same one again.
    ///
    /// - Throws: An error if the test ends too early.
    @Test func forgetsWhatItHasSaid() async throws {
        let news = News()
        let toolbar = DbfToolbar("Text gestalten", status: Bindable(news).sentence) { EmptyView() }
        let page = OpenPage(toolbar)
        for _ in 0..<40 where news.sentence != nil { try await Task.sleep(for: .milliseconds(250)) }
        withExtendedLifetime(page) { #expect(news.sentence == nil) }
    }
}
