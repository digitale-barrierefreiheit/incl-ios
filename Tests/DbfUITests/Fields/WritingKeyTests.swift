import Testing
import UIKit

@testable import DbfUI

/// The tab key of a connected keyboard does in a text area what people know from other fields.
@MainActor
struct WritingKeyTests {
    /// The tab key leads on, and with the shift key back.
    @Test func leadsToTheFieldsAround() {
        let commands = [WritingKey.nextField, .previousField].map(\.command)
        #expect(commands.map(\.input) == ["\t", "\t"])
        #expect(commands.map(\.modifierFlags) == [[], .shift])
    }

    /// The text gets a key only after the command, because it would write a tab.
    ///
    /// - Parameter key: The key.
    @Test(arguments: WritingKey.allCases)
    func comesBeforeTheText(key: WritingKey) {
        #expect(key.command.wantsPriorityOverSystemBehavior)
    }
}
