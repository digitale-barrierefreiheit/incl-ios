import SwiftUI

/// What VoiceOver says after people have pressed a button.
extension View {
    /// Lets VoiceOver say a sentence, as soon as it has read the button once more.
    ///
    /// The sentence is taken back then. Otherwise people would hear it again whenever they come back to the
    /// page, and never twice after two presses with the same result.
    ///
    /// - Parameter sentence: The sentence, as long as nobody has heard it.
    /// - Returns: The view.
    func announcesOnce(_ sentence: Binding<String?>) -> some View {
        task(id: sentence.wrappedValue) {
            guard let words = sentence.wrappedValue else { return }
            try? await Task.sleep(for: VoiceOver.timeToNoticeViews)
            guard !Task.isCancelled else { return }
            Announcement(words, priority: .default).post()
            sentence.wrappedValue = nil
        }
    }
}
