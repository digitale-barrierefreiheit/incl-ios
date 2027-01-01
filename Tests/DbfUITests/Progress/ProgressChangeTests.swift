import Testing

@testable import DbfUI

/// VoiceOver finds its way when the bar appears or vanishes while it reads there.
struct ProgressChangeTests {
    /// If VoiceOver has read the button that begins, it goes on to the bar, and says what the bar says only
    /// once.
    @Test func leadsVoiceOverToTheBar() {
        let start = ProgressChange(isRunning: true, isPartRead: true)
        #expect(start.hasLostItsPlace)
        #expect(!start.isWorthSaying)
    }

    /// If VoiceOver reads something else on the page, it stays there and only hears what has changed.
    @Test func leavesVoiceOverWhereItIs() {
        for isRunning in [true, false] {
            let change = ProgressChange(isRunning: isRunning, isPartRead: false)
            #expect(!change.hasLostItsPlace)
            #expect(change.isWorthSaying)
        }
    }

    /// If something small ends before VoiceOver has gone on to the bar, it goes on to what follows.
    @Test func leadsVoiceOverOnAfterAQuickEnd() {
        let start = ProgressChange(isRunning: true, isPartRead: true)
        let end = ProgressChange(isRunning: false, isPartRead: false, after: start)
        #expect(end.hasLostItsPlace)
        #expect(end.isWorthSaying)
    }
}
