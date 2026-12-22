import Accessibility
import SwiftUI

/// Something that VoiceOver says without being asked.
struct Announcement: Equatable {
    /// The words, and how urgent they are.
    private let words: AttributedString

    /// Prepares an announcement.
    ///
    /// - Parameters:
    ///   - words: What VoiceOver says.
    ///   - priority: Whether the words interrupt others or wait for them.
    init(
        _ words: String,
        priority: AttributeScopes.AccessibilityAttributes.AnnouncementPriorityAttribute.AnnouncementPriority
    ) {
        var urgentWords = AttributedString(words)
        urgentWords.accessibilitySpeechAnnouncementPriority = priority
        self.words = urgentWords
    }

    /// Lets VoiceOver say the words, if it runs.
    func post() {
        AccessibilityNotification.Announcement(words).post()
    }
}
