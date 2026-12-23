import Foundation
import Testing

@testable import DbfUI

/// VoiceOver says what has happened when a notice appears.
struct AnnouncementTests {
    /// The word for the type comes first, as in the heading of the notice.
    @Test func startsWithTheType() {
        let title = "Dein Antrag ist angekommen."
        let words = Announcement("Erledigt: Dein Antrag ist angekommen.", priority: .low)
        #expect(DbfNoticeAnnouncement.polite.announcement(of: title, as: "Erledigt") == words)
    }

    /// Only what is urgent interrupts VoiceOver.
    @Test func interruptsOnlyForUrgentWords() {
        let title = "Der Antrag wurde nicht gesendet."
        let words = "Fehler: Der Antrag wurde nicht gesendet."
        let urgent = DbfNoticeAnnouncement.assertive.announcement(of: title, as: "Fehler")
        let patient = DbfNoticeAnnouncement.polite.announcement(of: title, as: "Fehler")
        #expect(urgent == Announcement(words, priority: .high))
        #expect(patient == Announcement(words, priority: .low))
    }
}
