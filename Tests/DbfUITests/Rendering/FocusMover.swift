import UIKit

/// What moves the focus on a page.
enum FocusMover {
    /// Somebody who uses VoiceOver.
    case voiceOver

    /// Switch Control, which goes through a page by itself.
    case switchControl

    /// Somebody who presses the tab key.
    case keyboard

    /// The system, which looks for another element if the one with the focus of a keyboard has gone.
    case system

    /// Tells what the system would say about a step of the focus.
    ///
    /// - Parameter frame: Where the element stands on the screen that has the focus now.
    /// - Returns: The news.
    @MainActor
    func news(ofStepTo frame: CGRect) -> Notification {
        switch self {
        case .voiceOver: news(ofStepTo: frame, with: .notificationVoiceOver)
        case .switchControl: news(ofStepTo: frame, with: .notificationSwitchControl)
        case .keyboard: ToldStep(to: frame, in: .next).news
        case .system: ToldStep(to: frame, in: []).news
        }
    }

    /// Tells what the system would say about a step of an assistive app.
    ///
    /// - Parameters:
    ///   - frame: Where the element stands on the screen that has the focus now.
    ///   - app: The assistive app.
    /// - Returns: The news.
    @MainActor
    private func news(
        ofStepTo frame: CGRect,
        with app: UIAccessibility.AssistiveTechnologyIdentifier
    ) -> Notification {
        let element = UIView()
        element.accessibilityFrame = frame
        return Notification(
            name: UIAccessibility.elementFocusedNotification,
            userInfo: [
                UIAccessibility.focusedElementUserInfoKey: element,
                UIAccessibility.assistiveTechnologyUserInfoKey: app.rawValue,
            ]
        )
    }
}
