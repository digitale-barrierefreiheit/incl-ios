/// How VoiceOver reads a notice that appears while people use the app.
public enum DbfNoticeAnnouncement: CaseIterable, Sendable {
    /// VoiceOver first finishes what it reads now.
    ///
    /// This is right for most notices.
    case polite

    /// VoiceOver interrupts what it reads now.
    ///
    /// This is only for errors that people have to know at once.
    case assertive
}

/// What VoiceOver says.
extension DbfNoticeAnnouncement {
    /// Prepares the words, which are the same as in the heading of the notice.
    ///
    /// - Parameters:
    ///   - title: What has happened.
    ///   - kind: The word for the type of the notice, or the words that take its place.
    /// - Returns: Both in one sentence.
    func announcement(of title: String, as kind: String) -> Announcement {
        Announcement(Words.remark(kind, about: title), priority: self == .assertive ? .high : .low)
    }
}
