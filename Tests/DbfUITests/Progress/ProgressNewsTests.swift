import SwiftUI
import Testing

@testable import DbfUI

/// People hear when something begins and when it is done, and nothing in between.
@MainActor
struct ProgressNewsTests {
    /// The beginning is news, and so is the end if everything is done.
    ///
    /// - Parameters:
    ///   - isRunning: Whether something goes on.
    ///   - value: How many of 8 files are done.
    ///   - news: What VoiceOver says.
    @Test(arguments: [
        (true, 0, "Deine Dateien werden hochgeladen"), (false, 8, "Deine Dateien sind hochgeladen."),
        (false, 3, nil),
    ])
    func tellsWhatHasChanged(isRunning: Bool, value: Double, news: String?) {
        let progress = DbfProgress(
            "Deine Dateien werden hochgeladen",
            isRunning: isRunning,
            value: value,
            total: 8,
            valueText: "\(Int(value)) von 8 Dateien",
            doneLabel: "Deine Dateien sind hochgeladen."
        ) {}
        #expect(progress.news.map { String(localized: $0) } == news)
    }
}
