import Foundation
import Testing

@testable import DbfUI

/// VoiceOver says what has happened after an action.
struct AnnouncementTests {
    /// The word for the type comes first.
    @Test func startsWithTheType() {
        let success = DbfNoticeType.success.announcement(of: "Der Antrag wurde gesendet.", isUrgent: false)
        #expect(success == Announcement("Erledigt: Der Antrag wurde gesendet.", priority: .low))
    }

    /// Only what is urgent interrupts VoiceOver.
    ///
    /// Everything else waits, also an error.
    ///
    /// - Parameter type: What the notice is about.
    @Test(arguments: DbfNoticeType.allCases)
    func interruptsOnlyForUrgentWords(type: DbfNoticeType) {
        let words = "\(type.word): Die Verbindung ist abgebrochen."
        let urgent = type.announcement(of: "Die Verbindung ist abgebrochen.", isUrgent: true)
        let patient = type.announcement(of: "Die Verbindung ist abgebrochen.", isUrgent: false)
        #expect(urgent == Announcement(words, priority: .high))
        #expect(patient == Announcement(words, priority: .low))
    }
}
