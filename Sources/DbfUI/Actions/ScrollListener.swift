import UIKit

/// Hears when people scroll anywhere in a window, with a finger, a mouse or a trackpad.
///
/// Every other gesture works as before.
@MainActor
final class ScrollListener: NSObject, UIGestureRecognizerDelegate {
    /// What happens then.
    private let onScroll: @MainActor () -> Void

    /// Notices the movement.
    private lazy var recognizer: UIPanGestureRecognizer = {
        let pan = UIPanGestureRecognizer()
        pan.allowedScrollTypesMask = .all
        pan.delegate = self
        return pan
    }()

    /// Prepares to listen.
    ///
    /// - Parameter onScroll: What happens when people scroll.
    init(onScroll: @escaping @MainActor () -> Void) {
        self.onScroll = onScroll
    }

    /// Listens in a window, and no longer in the one before.
    ///
    /// - Parameter window: The window.
    func listen(in window: UIWindow) {
        guard recognizer.view !== window else { return }
        recognizer.view?.removeGestureRecognizer(recognizer)
        window.addGestureRecognizer(recognizer)
    }

    /// Tells about the movement, and leaves it to the other gestures.
    ///
    /// - Parameter gestureRecognizer: What has noticed the movement.
    /// - Returns: Always `false`, so that the movement stays without any effect here.
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        onScroll()
        return false
    }

    /// Hears a movement also when the page follows it.
    ///
    /// - Parameters:
    ///   - gestureRecognizer: What notices the movement here.
    ///   - otherGestureRecognizer: What notices the movement elsewhere, such as in the page.
    /// - Returns: Always `true`, so that none gets in the way of the other.
    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer
    ) -> Bool {
        true
    }
}
