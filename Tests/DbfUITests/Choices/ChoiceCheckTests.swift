import SwiftUI
import Testing

@testable import DbfUI

/// The library finds groups that would leave people without help.
struct ChoiceCheckTests {
    /// Checks a group with two possibilities.
    ///
    /// - Parameters:
    ///   - second: The second possibility.
    ///   - hint: The hint for the whole group.
    ///   - isEnabled: Whether people can use the group.
    /// - Returns: The check.
    private func check(
        second: Choice<Int> = Choice(value: 2, label: "Zwei"),
        hint: LocalizedStringKey? = nil,
        isEnabled: Bool = true
    ) -> ChoiceCheck<Int> {
        ChoiceCheck(choices: [Choice(value: 1, label: "Eins"), second], hint: hint, isEnabled: isEnabled)
    }

    /// Whoever cannot choose something learns why.
    @Test func asksForAReason() {
        #expect(!check().isUnexplained)
        #expect(check(second: Choice(value: 2, label: "Zwei", isDisabled: true)).isUnexplained)
        #expect(
            !check(second: Choice(value: 2, label: "Zwei", hint: "Ausgebucht.", isDisabled: true))
                .isUnexplained
        )
    }

    /// A group that nobody can use needs one reason for all of its possibilities.
    @Test func asksForAReasonForTheWholeGroup() {
        #expect(check(isEnabled: false).isUnexplained)
        #expect(!check(hint: "Die Wahl beginnt am 1. März.", isEnabled: false).isUnexplained)
    }

    /// Either every possibility has a symbol or none.
    @Test func findsMixedSymbols() {
        #expect(!check().hasMixedIcons)
        #expect(check(second: Choice(value: 2, label: "Zwei", icon: .captions)).hasMixedIcons)
    }

    /// People can reach what is chosen, unless they cannot use the group at all.
    @Test func findsAChoiceOutOfReach() {
        let second = Choice(value: 2, label: "Zwei", isDisabled: true)
        #expect(check(second: second).isOutOfReach(2))
        #expect(!check(second: second).isOutOfReach(1))
        #expect(!check(second: second, isEnabled: false).isOutOfReach(2))
    }
}
