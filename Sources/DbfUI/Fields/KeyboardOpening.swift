import Combine
import UIKit

/// The moment in which the keyboard opens, and the page gets less room.
@MainActor
enum KeyboardOpening {
    /// Tells that the keyboard has opened, or that people have moved to another field meanwhile.
    static let news = NotificationCenter.default.publisher(for: UIResponder.keyboardDidShowNotification)

    /// The time before each look at the page after that: at once, and when the system has moved the page by
    /// itself.
    static let pauses = [Duration.milliseconds(20), .milliseconds(400)]
}
