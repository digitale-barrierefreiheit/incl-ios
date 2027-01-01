import Testing
import UIKit

@testable import DbfUI

/// Tests of what the library hears after the last action.
extension LastActionInPages {
    /// A page that glides is moved by people, and one that jumps by the library.
    ///
    /// It glides after a tap on the status bar or a key, and with VoiceOver and Voice Control. Without an
    /// app, no page glides by itself.
    @MainActor
    struct GlideListenerTests {
        /// The time after which the listener has looked at a movement.
        private static let moment = Duration.milliseconds(50)

        /// The library forgets the last action only if the page glides.
        ///
        /// - Parameter isGliding: Whether people see the page move.
        /// - Throws: An error if the test ends too early.
        @Test(arguments: [true, false])
        func hearsWhetherThePageGlides(isGliding: Bool) async throws {
            let forgets = try await forgetsTheAction { $0.move(isGliding: isGliding) }
            #expect(forgets == isGliding)
        }

        /// When the keyboard has opened, the system lets the page glide to the line in which people write.
        ///
        /// The system may hear of the keyboard before the library does.
        ///
        /// - Parameter isFaster: Whether the page glides before the library hears of the keyboard.
        /// - Throws: An error if the test ends too early.
        @Test(arguments: [true, false])
        func overlooksHowTheSystemFollowsTheKeyboard(isFaster: Bool) async throws {
            let forgets = try await forgetsTheAction { page in
                if isFaster { page.move(isGliding: true) }
                NotificationCenter.default.post(name: UIResponder.keyboardDidShowNotification, object: nil)
                if !isFaster { page.move(isGliding: true) }
            }
            #expect(!forgets)
        }

        /// Lets something happen to a page after an action.
        ///
        /// - Parameter change: What happens.
        /// - Returns: Whether the library has forgotten the action.
        /// - Throws: An error if the test ends too early.
        private func forgetsTheAction(after change: (GlidingPage) -> Void) async throws -> Bool {
            let (action, page) = (LastAction(), GlidingPage())
            let listener = GlideListener { action.forget() }
            action.begin(at: Place())
            listener.listen(to: [page])
            change(page)
            try await Task.sleep(for: Self.moment)
            return withExtendedLifetime(listener) { action.control == nil }
        }
    }
}

/// A page that a test moves.
private final class GlidingPage: UIScrollView {
    /// Whether people see the page move.
    private var isGliding = false

    /// What the system tells about the movement.
    override var isScrollAnimating: Bool { isGliding }

    /// Moves the page.
    ///
    /// - Parameter isGliding: Whether people see it.
    func move(isGliding: Bool) {
        self.isGliding = isGliding
        contentOffset.y = 300
    }
}
