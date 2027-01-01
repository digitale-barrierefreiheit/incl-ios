import DbfDesign
import SwiftUI
import Testing

@testable import DbfUI

/// How a test uses a control.
@MainActor
private final class Hand {
    /// Starts the action of the control.
    var use: (@MainActor () -> Bool)?
}

/// Tests of the controls at which actions begin.
extension LastActionInPages {
    /// A control stays the same while people use it, and the library always knows where it stands.
    @MainActor
    @Suite(.timeLimit(.minutes(1)))
    struct ActionStartTests {
        /// Nothing appears behind a control when people use it.
        ///
        /// Otherwise VoiceOver would get a new element for the control, and lose the one that it has read.
        ///
        /// - Throws: An error if the test ends too early, or if the control does not appear.
        @Test func changesNothingBehindTheControl() async throws {
            let (hand, place) = (Hand(), Place())
            let page = OpenPage(control(for: hand).marked(as: place))
            try await page.waitUntilItRests(with: place)
            let views = page.views.count
            let use = try #require(hand.use)
            #expect(use())
            try await page.waitUntilItRests(with: place)
            #expect(page.views.count == views)
        }

        /// The page can show the control as soon as an action has begun there.
        ///
        /// - Throws: An error if the test ends too early, or if the control does not appear.
        @Test func knowsWhereTheControlStands() async throws {
            let (hand, place) = (Hand(), Place())
            let page = OpenPage(control(for: hand).marked(as: place))
            try await page.waitUntilItRests(with: place)
            let use = try #require(hand.use)
            #expect(use())
            let control = try #require(LastAction.shared.control)
            #expect(try page.frame(of: control) == page.frame(of: place))
        }

        /// The second tap of a double tap counts for nothing if another control has taken the place.
        ///
        /// - Throws: An error if the test ends too early, or if the controls do not appear.
        @Test func countsASecondTapOnlyForTheFirstControl() async throws {
            let (first, second, place) = (Hand(), Hand(), Place())
            let controls = ZStack {
                control(for: first)
                control(for: second)
            }
            let page = OpenPage(controls.marked(as: place))
            try await page.waitUntilItRests(with: place)
            let (useFirst, useSecond) = (try #require(first.use), try #require(second.use))
            #expect(useFirst())
            #expect(!useSecond())
            #expect(useFirst())
        }

        /// Whoever scrolls another control to the same place means it, however quickly they use it.
        ///
        /// - Throws: An error if the test ends too early, or if the controls do not appear.
        @Test func countsForAControlThatSomebodyHasScrolledThere() async throws {
            let (first, second, place) = (Hand(), Hand(), Place())
            let distance: CGFloat = 1000
            let controls = VStack(spacing: 0) {
                control(for: first).marked(as: place)
                Color.clear.frame(height: distance - DbfTokens.Sizes.targetIos)
                control(for: second)
                Color.clear.frame(height: distance)
            }
            let page = OpenPage(ScrollView { controls })
            try await page.waitUntilItRests(with: place)
            let (useFirst, useSecond) = (try #require(first.use), try #require(second.use))
            let scroller = try #require(place.pages.first)
            #expect(useFirst())
            scroller.contentOffset.y += distance
            #expect(useSecond())
        }

        /// A control that a test uses.
        ///
        /// - Parameter hand: How the test uses it.
        /// - Returns: The control.
        private func control(for hand: Hand) -> some View {
            ActionStart { begin in
                Color.clear
                    .frame(width: DbfTokens.Sizes.targetIos, height: DbfTokens.Sizes.targetIos)
                    .onAppear { hand.use = begin }
            }
        }
    }
}
