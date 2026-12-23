import SwiftUI
import Testing

@testable import DbfUI

/// Hints below several controls help without repeating themselves.
struct HintListTests {
    /// The hints of five controls, two of which have the same one.
    private let hints: [LocalizedStringKey?] = [nil, "Ausgebucht.", "Nur online.", nil, "Ausgebucht."]

    /// Every hint stands there once, in the order of the controls.
    @Test func leavesOutRepetitions() {
        #expect(HintList.unique(hints) == ["Ausgebucht.", "Nur online."])
        #expect(HintList.unique([nil, nil]).isEmpty)
    }

    /// What several controls share is known, so that it can stand below all of them.
    @Test func findsWhatControlsShare() {
        #expect(HintList.shared(by: hints) == ["Ausgebucht."])
        #expect(HintList.shared(by: [nil, nil, "Nur online."]).isEmpty)
    }
}
