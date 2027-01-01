import Testing

@testable import DbfUI

/// Tests of the notices that answer.
extension LastActionInPages {
    /// A notice that answers an action comes into view by itself, whatever its page is made of.
    @MainActor
    @Suite(.timeLimit(.minutes(1)))
    struct NoticePlaceTests {
        /// The button and the notice.
        private let parts = AnswerPage.Parts()

        /// People see the whole notice and the button that they have pressed.
        ///
        /// - Parameter structure: What the page is made of.
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        @Test(arguments: AnswerPage.Structure.allCases)
        func showsTheNoticeWithItsButton(in structure: AnswerPage.Structure) async throws {
            let page = try await pageAfterPress(in: structure)
            #expect(try page.shows(parts.button))
            #expect(try page.shows(parts.notice))
        }

        /// A notice that appears by itself leaves the page where it is, even if somebody waits for another.
        ///
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        @Test func keepsThePageStillIfItAppearsByItself() async throws {
            let page = try await pageAfterPress(in: .stack, isUnprompted: true)
            #expect(try !page.shows(parts.notice))
        }

        /// Whoever has gone on to a button far away meanwhile stays there.
        ///
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        @Test func keepsThePageStillAfterAnActionFarAway() async throws {
            let page = try await pageAfterPress(in: .stack, followedBy: parts.otherButton)
            #expect(try !page.shows(parts.notice))
        }

        /// A notice still comes into view if its button has vanished, such as with what it has deleted.
        ///
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        @Test func showsTheNoticeInThePlaceOfItsButton() async throws {
            let page = try await pageAfterPress(in: .stack, followedBy: Place())
            #expect(try page.shows(parts.notice))
        }

        /// The second tap of a double tap counts for nothing also where the page has moved to the notice.
        ///
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        @Test func keepsASecondTapFromWhatComesIntoView() async throws {
            let page = OpenPage(AnswerPage(structure: .stack, isUnprompted: false, parts: parts))
            try await page.waitUntilItRests(with: parts.button)
            let first = Press(of: parts.button)
            #expect(LastPress.shared.isFollowed(by: first))
            try await show(in: page, after: [parts.button])
            let second = Press(
                button: parts.notice,
                frame: first.frame,
                pages: Press(of: parts.notice).pages,
                moment: first.moment + .milliseconds(300)
            )
            let (before, now) = (try #require(first.pages.first), try #require(second.pages.first))
            #expect(now.isScrolled(since: before))
            #expect(!LastPress.shared.isFollowed(by: second))
        }

        /// The keyboard may open after the notice, such as behind a question that people have just answered.
        ///
        /// Whoever has gone on by themselves opens it to write, and the page belongs to them.
        ///
        /// - Parameter hasGoneOn: Whether people have gone on.
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        @Test(arguments: [false, true])
        func staysAboveAKeyboard(hasGoneOn: Bool) async throws {
            let page = try await pageAfterPress(in: .stack)
            if !hasGoneOn { LastAction.shared.begin(at: parts.button) }
            page.openKeyboard(height: 240)
            try await page.waitUntilItRests(with: parts.notice)
            LastAction.shared.forget()
            #expect(try page.shows(parts.notice) == !hasGoneOn)
        }

        /// Opens a page, uses its button and lets the notice appear.
        ///
        /// - Parameters:
        ///   - structure: What the page is made of.
        ///   - isUnprompted: Whether the notice appears by itself.
        ///   - other: The place of the button that people use after the first one, if they do.
        /// - Returns: The page with the notice.
        /// - Throws: An error if the test ends too early, or if a part does not appear.
        private func pageAfterPress(
            in structure: AnswerPage.Structure,
            isUnprompted: Bool = false,
            followedBy other: Place? = nil
        ) async throws -> OpenPage {
            let page = OpenPage(AnswerPage(structure: structure, isUnprompted: isUnprompted, parts: parts))
            try await page.waitUntilItRests(with: parts.button)
            try await show(in: page, after: [parts.button, other].compactMap { $0 })
            return page
        }

        /// Lets the notice appear after people have used some buttons.
        ///
        /// - Parameters:
        ///   - page: The page.
        ///   - buttons: The places of the buttons.
        /// - Throws: An error if the test ends too early, or if the notice does not appear.
        private func show(in page: OpenPage, after buttons: [Place]) async throws {
            for button in buttons { LastAction.shared.begin(at: button) }
            parts.hasNotice = true
            try await page.waitUntilItRests(with: parts.notice)
            LastAction.shared.forget()
        }
    }
}
