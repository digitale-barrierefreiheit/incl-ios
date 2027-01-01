import SwiftUI

/// Tells people about a notice that appears while they use the app, and again when its title changes.
///
/// VoiceOver reads the title. If the notice answers an action, the page shows the control at which the action
/// has begun, and then the notice.
struct NoticeArrival: ViewModifier {
    /// How often the page tries to show the notice.
    ///
    /// On iOS 18, a lazy stack takes the first movement back while it creates more of its parts.
    private static let attempts = 3

    /// The time between two attempts, in which the page takes on its new parts.
    private static let timeBetweenAttempts = Duration.milliseconds(20)

    /// What VoiceOver says, or nothing if the notice is a part of the page.
    let announcement: Announcement?

    /// Whether the notice appears by itself, so that the page stays where it is.
    let isUnprompted: Bool

    /// What people already know.
    ///
    /// Whoever comes back to the page later hears nothing again and stays where they were.
    @State private var knownAnnouncement: Announcement?

    /// The place of the notice on the page.
    @State private var place = Place()

    /// Watches the title.
    ///
    /// - Parameter content: The notice.
    /// - Returns: The notice as it is.
    func body(content: Content) -> some View {
        content
            .marked(as: announcement == nil ? nil : place)
            .task(id: announcement) { await arrive() }
            .onReceive(KeyboardOpening.news) { _ in Task { await stayAboveKeyboard() } }
    }

    /// Lets VoiceOver read the title and the page show the notice, unless people know it already.
    private func arrive() async {
        guard let announcement, announcement != knownAnnouncement else { return }
        knownAnnouncement = announcement
        announcement.post()
        if !isUnprompted, await place.isOnPage() { await comeIntoView() }
    }

    /// Lets the page show the notice again if the keyboard has opened after it.
    ///
    /// Behind a question, the keyboard closes and comes back only a moment after the answer.
    private func stayAboveKeyboard() async {
        guard announcement != nil, announcement == knownAnnouncement, !isUnprompted else { return }
        for pause in KeyboardOpening.pauses {
            guard (try? await Task.sleep(for: pause)) != nil else { return }
            await comeIntoView()
        }
    }

    /// Lets the page show the control and the notice, as long as somebody waits for the answer and the notice
    /// stands there.
    private func comeIntoView() async {
        for _ in 0..<Self.attempts {
            guard let control = LastAction.shared.control, answers(control) else { return }
            LastPress.shared.expectAnswer()
            control.comeIntoView()
            place.comeIntoView()
            guard (try? await Task.sleep(for: Self.timeBetweenAttempts)) != nil else { return }
        }
    }

    /// Tells whether the notice may answer the action at a control.
    ///
    /// - Parameter control: The place of the control.
    /// - Returns: Whether the control stands near the notice in the same window, or has vanished.
    private func answers(_ control: Place) -> Bool {
        guard let window = place.mark?.window, (control.mark?.window ?? window) === window
        else { return false }
        return AnswerPlace(notice: place.frame, windowHeight: window.bounds.height).answers(control.frame)
    }
}
