import Combine
import UIKit

/// Hears when people move a page without a finger, so that it glides to another place.
///
/// It does so after a tap on the status bar and after a key, and when people scroll with VoiceOver, Voice
/// Control or Switch Control. The library itself moves a page to its answer at once.
@MainActor
final class GlideListener {
    /// What happens then.
    private let onGliding: @MainActor () -> Void

    /// When the keyboard has opened last, or nothing if it has not since the listener exists.
    private var opening: ContinuousClock.Instant?

    /// Hears as long as the listener exists that the keyboard has opened.
    private var subscription: AnyCancellable?

    /// Notices each movement of the pages, as long as the listener keeps it.
    private var movements: [NSKeyValueObservation] = []

    /// Prepares to listen.
    ///
    /// - Parameter onGliding: What happens when people let a page glide.
    init(onGliding: @escaping @MainActor () -> Void) {
        self.onGliding = onGliding
        subscription = KeyboardOpening.news.sink { [weak self] _ in self?.opening = .now }
    }

    /// Listens to pages, and no longer to those before.
    ///
    /// - Parameter pages: Everything that scrolls around a control.
    func listen(to pages: [UIScrollView]) {
        movements = pages.map { page in
            page.observe(\.contentOffset) { [weak self] page, _ in
                MainActor.assumeIsolated { self?.hear(page) }
            }
        }
    }

    /// Hears that a page moves.
    ///
    /// The system may follow the keyboard before the listener hears that it has opened. That is why the
    /// listener looks a moment later who has moved the page.
    ///
    /// - Parameter page: The page.
    private func hear(_ page: UIScrollView) {
        guard page.isScrollAnimating else { return }
        let glide = Glide(moment: .now)
        Task {
            if glide.isMadeByPeople(after: opening) { onGliding() }
        }
    }
}
