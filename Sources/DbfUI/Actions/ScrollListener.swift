import SwiftUI
import UIKit

/// Hears when people scroll anywhere in the window, with a finger, a mouse or a trackpad.
///
/// The view itself shows nothing, and every other gesture works as before.
struct ScrollListener: UIViewRepresentable {
    /// What happens then.
    let onScroll: @MainActor () -> Void

    /// Creates what listens.
    ///
    /// - Parameter context: The surroundings.
    /// - Returns: A view without content.
    func makeUIView(context: Context) -> PanListener {
        PanListener()
    }

    /// Hands over what happens then.
    ///
    /// - Parameters:
    ///   - listener: The view without content.
    ///   - context: The surroundings.
    func updateUIView(_ listener: PanListener, context: Context) {
        listener.onPan = onScroll
    }
}

/// Hears fingers that move over the window in which it stands.
final class PanListener: UIView, UIGestureRecognizerDelegate {
    /// What happens then.
    var onPan: @MainActor () -> Void = {}

    /// Notices the movement.
    private lazy var recognizer: UIPanGestureRecognizer = {
        let pan = UIPanGestureRecognizer()
        pan.allowedScrollTypesMask = .all
        pan.delegate = self
        return pan
    }()

    /// Begins to listen to the new window, and no longer to the old one.
    ///
    /// - Parameter newWindow: The new window, or nothing if the view disappears.
    override func willMove(toWindow newWindow: UIWindow?) {
        super.willMove(toWindow: newWindow)
        window?.removeGestureRecognizer(recognizer)
        newWindow?.addGestureRecognizer(recognizer)
    }

    /// Tells about the movement, and leaves it to the other gestures.
    ///
    /// - Parameter gestureRecognizer: What has noticed the movement.
    /// - Returns: Always `false`, so that the movement stays without any effect here.
    override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        onPan()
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
