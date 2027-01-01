import UIKit

/// What the system tells about a step of the focus of a keyboard.
///
/// Only UIKit can create a `UIFocusUpdateContext`, so a test tells such a step with a value of its own.
@MainActor
protocol KeyboardStep {
    /// The element that has the focus now, or nothing if none has it.
    var nextFocusedItem: (any UIFocusItem)? { get }

    /// The direction in which people have gone, or none if the system has looked for the element by itself.
    var focusHeading: UIFocusHeading { get }
}

/// What UIKit itself tells.
extension UIFocusUpdateContext: KeyboardStep {}
