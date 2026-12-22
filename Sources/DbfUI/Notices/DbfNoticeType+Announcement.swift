import Foundation

/// What VoiceOver says about notices.
extension DbfNoticeType {
    /// Lets VoiceOver say what a notice is about that appears after an action, as its focus stays where it
    /// is.
    ///
    /// ```swift
    /// DbfNoticeType.error.announce("Der Antrag wurde nicht gesendet.", isUrgent: true)
    /// ```
    ///
    /// - Parameters:
    ///   - title: What the notice is about, in the words of its title.
    ///   - isUrgent: Whether the words interrupt VoiceOver, because people have to know them at once, such as
    ///     about an error that would cost them their work. All others wait until VoiceOver has finished.
    @MainActor public func announce(_ title: LocalizedStringResource, isUrgent: Bool = false) {
        announcement(of: title, isUrgent: isUrgent).post()
    }

    /// Prepares what VoiceOver says.
    ///
    /// - Parameters:
    ///   - title: What the notice is about.
    ///   - isUrgent: Whether the words interrupt others.
    /// - Returns: The words, with the one for the type before them.
    func announcement(of title: LocalizedStringResource, isUrgent: Bool) -> Announcement {
        Announcement(
            Words.remark(word, about: String(localized: title)),
            priority: isUrgent ? .high : .low
        )
    }
}
