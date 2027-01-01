import Combine
import UIKit

/// A step of the focus of a keyboard or of an assistive app, such as VoiceOver, from one element to another.
struct FocusStep {
    /// Whether people have moved the focus.
    ///
    /// Switch Control goes through a page by itself, and the system looks for another element if one has
    /// gone.
    let isMadeByPeople: Bool

    /// Where the element that has the focus now stands on the screen.
    let element: CGRect

    /// When the element has got the focus.
    let moment: ContinuousClock.Instant

    /// Tells whether the focus has gone from a control to something else.
    ///
    /// - Parameter control: Where the control stands on the screen, or nowhere if it has left the page.
    /// - Returns: Whether people have moved it, and the middle of the element lies outside of the control.
    func leaves(_ control: CGRect) -> Bool {
        isMadeByPeople && !control.contains(CGPoint(x: element.midX, y: element.midY))
    }
}

/// What the system tells about the focus.
extension FocusStep {
    /// Everything that the system tells about the focus of assistive apps and of a keyboard.
    @MainActor
    static let news = Publishers.MergeMany(
        [UIAccessibility.elementFocusedNotification, UIFocusSystem.didUpdateNotification]
            .map { NotificationCenter.default.publisher(for: $0) }
    )

    /// Reads the news that an element has got the focus, or nothing if they do not name it.
    ///
    /// - Parameter news: What the system tells.
    @MainActor
    init?(_ news: Notification) {
        let key = news.userInfo?[UIFocusSystem.focusUpdateContextUserInfoKey] as? any KeyboardStep
        let named = key?.nextFocusedItem ?? news.userInfo?[UIAccessibility.focusedElementUserInfoKey]
        guard let element = named as? NSObject else { return nil }
        let app = news.userInfo?[UIAccessibility.assistiveTechnologyUserInfoKey] as? String
        self.init(
            isMadeByPeople: key.map { !$0.focusHeading.isEmpty }
                ?? (app != UIAccessibility.AssistiveTechnologyIdentifier.notificationSwitchControl.rawValue),
            element: element.accessibilityFrame,
            moment: .now
        )
    }
}
