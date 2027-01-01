import SwiftUI
import Testing

@testable import DbfUI

/// People hear what waits in an area as soon as they hear its name.
struct DestinationTests {
    /// The words for the number belong to the name as long as something waits.
    @Test func saysWhatWaits() {
        let messages = DbfDestination(1, "Nachrichten", icon: .mail, count: 3, countLabel: "3 neue")
        #expect(messages.spokenCount == "3 neue")
        let nothingNew = DbfDestination(1, "Nachrichten", icon: .mail, count: 0, countLabel: "0 neue")
        #expect(nothingNew.spokenCount == nil)
    }

    /// Developers learn that a number alone says nothing to people who cannot see it.
    ///
    /// - Parameters:
    ///   - count: How much waits.
    ///   - countLabel: What VoiceOver says in place of the number.
    ///   - isUnexplained: Whether words are missing.
    @Test(arguments: [(3, nil, true), (3, "3 neue", false), (0, nil, false)])
    func noticesNumbersWithoutWords(count: Int, countLabel: String?, isUnexplained: Bool) {
        let words = countLabel.map { LocalizedStringKey($0) }
        let messages = DbfDestination(1, "Nachrichten", icon: .mail, count: count, countLabel: words)
        #expect(messages.isCountUnexplained == isUnexplained)
    }
}
