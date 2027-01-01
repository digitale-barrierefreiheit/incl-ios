import Observation
import SwiftUI
import Testing

@testable import DbfUI

/// An app hears only of choices that change something.
@MainActor
struct ChosenAgainTests {
    /// How somebody wants to see the events, in an app that loads them anew after every choice.
    @Observable
    final class EventView {
        /// The view that people have chosen.
        var name = "Liste" {
            didSet { choices += 1 }
        }

        /// How often the app has heard of a choice.
        @ObservationIgnored private(set) var choices = 0
    }

    /// Another choice reaches the app, and the same one a second time does not.
    @Test func reachTheAppOnlyOnce() {
        let view = EventView()
        let chosenName = Bindable(view).name
        chosenName.choose("Liste")
        #expect(view.choices == 0)
        chosenName.choose("Kalender")
        chosenName.choose("Kalender")
        #expect(view.name == "Kalender")
        #expect(view.choices == 1)
    }
}
