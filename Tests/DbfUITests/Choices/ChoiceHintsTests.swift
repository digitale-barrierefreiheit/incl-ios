import SwiftUI
import Testing

@testable import DbfUI

/// Hints below a group help without repeating themselves.
struct ChoiceHintsTests {
    /// Every hint stands there once, in the order of the possibilities.
    @Test func leavesOutRepetitions() {
        let hints: [LocalizedStringKey?] = [nil, "Ausgebucht.", "Nur online.", nil, "Ausgebucht."]
        #expect(ChoiceHints.unique(hints) == ["Ausgebucht.", "Nur online."])
        #expect(ChoiceHints.unique([nil, nil]).isEmpty)
    }
}
