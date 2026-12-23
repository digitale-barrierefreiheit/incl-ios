import UIKit

/// Finds the window in which it stands and sets it up.
final class WindowFinder: UIView {
    /// Sets up the window, again after each change of the text size of the device.
    var setUp: @MainActor (UIWindow) -> Void = { _ in } {
        didSet { setUpWindow() }
    }

    /// Stands for the wish to hear of a new text size of the device.
    private var registration: (any UITraitChangeRegistration)?

    /// Begins to follow the device of the new window, and no longer that of the old one.
    ///
    /// - Parameter newWindow: The new window, or nothing if the view disappears.
    override func willMove(toWindow newWindow: UIWindow?) {
        super.willMove(toWindow: newWindow)
        if let registration { window?.windowScene?.unregisterForTraitChanges(registration) }
        let device = newWindow?.windowScene
        let textSize: [UITrait] = [UITraitPreferredContentSizeCategory.self]
        registration = device?.registerForTraitChanges(textSize) { [weak self] (_: UIWindowScene, _) in
            self?.setUpWindow()
        }
    }

    /// Sets up the window as soon as there is one.
    override func didMoveToWindow() {
        super.didMoveToWindow()
        setUpWindow()
    }

    /// Sets up the window, if there is one.
    private func setUpWindow() {
        if let window { setUp(window) }
    }
}
