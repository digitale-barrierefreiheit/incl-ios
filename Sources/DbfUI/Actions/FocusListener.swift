import Combine
import UIKit

/// Hears when people move the focus of a keyboard or of an assistive app, such as VoiceOver, away from a
/// control.
@MainActor
final class FocusListener {
    /// The control, or nothing before the first one.
    private weak var control: Place?

    /// The way of the focus since people have used the control.
    private var walk = FocusWalk()

    /// Hears the news as long as the listener exists.
    private var subscription: AnyCancellable?

    /// Prepares to listen.
    ///
    /// - Parameter onLeaving: What happens when people go on to something else.
    init(onLeaving: @escaping @MainActor () -> Void) {
        subscription = FocusStep.news
            .receive(on: DispatchQueue.main)
            .sink { [weak self] news in
                if let step = FocusStep(news), self?.leavesControl(with: step) == true { onLeaving() }
            }
    }

    /// Listens to the focus around a control, and no longer around the one before.
    ///
    /// - Parameter control: The place of the control.
    func listen(around control: Place) {
        self.control = control
        walk = FocusWalk()
    }

    /// Tells whether people go on from the control to something else.
    ///
    /// - Parameter step: The next step of the focus.
    /// - Returns: Whether they do. They do not if nobody has used a control yet.
    private func leavesControl(with step: FocusStep) -> Bool {
        guard let control else { return false }
        return walk.leaves(control.frameOnScreen, reach: control.reach, with: step)
    }
}
