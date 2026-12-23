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
    }

    /// Lets VoiceOver read the title and the page show the notice, unless people know it already.
    private func arrive() async {
        guard let announcement, announcement != knownAnnouncement else { return }
        knownAnnouncement = announcement
        announcement.post()
        if !isUnprompted { await comeIntoView() }
    }

    /// Lets the page show the control and the notice, as long as somebody waits for the answer.
    private func comeIntoView() async {
        for _ in 0..<Self.attempts {
            guard await place.isOnPage(), let control = LastAction.shared.control else { return }
            control.comeIntoView()
            place.comeIntoView()
        }
    }
}
