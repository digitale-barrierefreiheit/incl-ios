import SwiftUI
import Testing

@testable import DbfUI

/// Hints below several controls help without repeating themselves.
struct HintListTests {
    /// Every hint stands there once, in the order of the controls.
    @Test func leavesOutRepetitions() {
        let hints: [LocalizedStringKey?] = [nil, "Ausgebucht.", "Nur online.", nil, "Ausgebucht."]
        #expect(HintList.unique(hints) == ["Ausgebucht.", "Nur online."])
        #expect(HintList.unique([nil, nil]).isEmpty)
    }
}
