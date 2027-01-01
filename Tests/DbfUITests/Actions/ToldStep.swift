import UIKit

@testable import DbfUI

/// A step of the focus of a keyboard, as a test tells it.
struct ToldStep: KeyboardStep {
    /// The element that has the focus now.
    let nextFocusedItem: (any UIFocusItem)?

    /// The direction in which people have gone, or none if the system has looked for the element by itself.
    let focusHeading: UIFocusHeading

    /// Creates a step.
    ///
    /// - Parameters:
    ///   - frame: Where the element stands on the screen.
    ///   - direction: The direction of the step.
    init(to frame: CGRect, in direction: UIFocusHeading) {
        let element = UIView()
        element.accessibilityFrame = frame
        nextFocusedItem = element
        focusHeading = direction
    }

    /// What the system would tell about the step.
    var news: Notification {
        Notification(
            name: UIFocusSystem.didUpdateNotification,
            userInfo: [UIFocusSystem.focusUpdateContextUserInfoKey: self]
        )
    }
}
