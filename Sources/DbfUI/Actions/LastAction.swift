import Observation

/// The action that somebody has started last, as long as they wait for its answer.
///
/// A notice that answers comes into view, and so does the control. Whoever scrolls or writes meanwhile is
/// busy with something else: the action is forgotten, and the page stays where it is.
@MainActor
@Observable
final class LastAction {
    /// The last action in the app.
    static let shared = LastAction()

    /// The place of the control at which the action has begun, or nothing if nobody waits for an answer.
    private(set) var control: Place?

    /// Remembers that an action begins.
    ///
    /// - Parameter control: The place of the control that people have used.
    func begin(at control: Place) {
        self.control = control
    }

    /// Forgets the action, because people go on to something else.
    func forget() {
        control = nil
    }
}
