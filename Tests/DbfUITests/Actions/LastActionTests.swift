import Testing

@testable import DbfUI

/// The library remembers at which control the last action has begun, as long as people wait for its answer.
@MainActor
struct LastActionTests {
    /// The last action of an app.
    private let action = LastAction()

    /// Nobody waits before the first action.
    @Test func beginsWithNothing() {
        #expect(action.control == nil)
    }

    /// An action knows its control.
    @Test func remembersItsControl() {
        let button = Place()
        action.begin(at: button)
        #expect(action.control === button)
    }

    /// Whoever uses another control waits only for the answer to that one.
    @Test func remembersOnlyTheLastControl() {
        let button = Place()
        action.begin(at: Place())
        action.begin(at: button)
        #expect(action.control === button)
    }

    /// Whoever goes on to something else waits no longer.
    @Test func forgetsItsControl() {
        action.begin(at: Place())
        action.forget()
        #expect(action.control == nil)
    }
}
