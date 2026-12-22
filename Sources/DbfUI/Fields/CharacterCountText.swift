import SwiftUI

/// Says below a text area how many characters are left.
///
/// It changes with every character. VoiceOver reads it only when people make a pause, and never after they
/// have left the text area.
struct CharacterCountText: View {
    /// What people do with the text area.
    ///
    /// Every change starts a new pause.
    private struct Writing: Equatable {
        /// What people have written.
        let text: String

        /// Whether they write now.
        let isFocused: Bool
    }

    /// How long nobody writes before VoiceOver reads the count.
    private static let pause = Duration.seconds(3)

    /// What people have written.
    let text: String

    /// How many characters the text may have.
    let limit: Int

    /// Whether people write in the text area now.
    let isFocused: Bool

    /// The count that people already know.
    @State private var knownCount: CharacterCount?

    /// The count.
    ///
    /// If the text is too long, it gets stronger, but not red: while people write, nothing is wrong yet.
    var body: some View {
        Text(verbatim: count.words)
            .monospacedDigit()
            .dbfTextStyle(count.isExceeded ? .label : .body)
            .foregroundStyle(.dbf(count.isExceeded ? .text : .textMuted))
            .onChange(of: isFocused) { knownCount = count.isExceeded ? nil : count }
            .task(id: Writing(text: text, isFocused: isFocused)) { await sayCountAfterPause() }
    }

    /// The count in this moment.
    private var count: CharacterCount {
        CharacterCount(of: text, limit: limit)
    }

    /// Waits for a pause and lets VoiceOver read the count, if it is news.
    private func sayCountAfterPause() async {
        guard isFocused, count != knownCount else { return }
        do {
            try await Task.sleep(for: Self.pause)
        } catch {
            return
        }
        knownCount = count
        Announcement(count.words, priority: .low).post()
    }
}
