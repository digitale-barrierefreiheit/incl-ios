import Testing

@testable import DbfUI

/// A notice that answers an action comes into view by itself, whatever its page is made of.
///
/// The library remembers one action for the whole app. That is why these tests run one after the other.
@MainActor
@Suite(.serialized, .timeLimit(.minutes(1)))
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

    /// A notice that appears by itself leaves the page where it is, even if somebody waits for another one.
    ///
    /// - Throws: An error if the test ends too early, or if a part does not appear.
    @Test func keepsThePageStillIfItAppearsByItself() async throws {
        let page = try await pageAfterPress(in: .stack, isUnprompted: true)
        #expect(try !page.shows(parts.notice))
    }

    /// Opens a page, uses its button and lets the notice appear.
    ///
    /// - Parameters:
    ///   - structure: What the page is made of.
    ///   - isUnprompted: Whether the notice appears by itself.
    /// - Returns: The page with the notice.
    /// - Throws: An error if the test ends too early, or if a part does not appear.
    private func pageAfterPress(
        in structure: AnswerPage.Structure,
        isUnprompted: Bool = false
    ) async throws -> OpenPage {
        let page = OpenPage(AnswerPage(structure: structure, isUnprompted: isUnprompted, parts: parts))
        try await page.waitUntilItRests(with: parts.button)
        LastAction.shared.begin(at: parts.button)
        parts.hasNotice = true
        try await page.waitUntilItRests(with: parts.notice)
        LastAction.shared.forget()
        return page
    }
}
