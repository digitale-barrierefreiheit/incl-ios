import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// The library hears when people go on to something else while they wait, also with VoiceOver or a keyboard.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct ActionWatchTests {
    /// The last action of an app.
    private let action = LastAction()

    /// The button at which it has begun, on its page.
    private let parts = AnswerPage.Parts()

    /// People move the focus to what stands below the button, or it stays there.
    ///
    /// - Parameters:
    ///   - distance: How far below the button the focus is.
    ///   - mover: What people use.
    /// - Throws: An error if the test ends too early, or if the page does not appear.
    @Test(arguments: [0, 100], [FocusMover.voiceOver, .keyboard])
    func hearsWhereTheFocusIs(_ distance: CGFloat, with mover: FocusMover) async throws {
        let page = try await pageAfterPress()
        try await page.focus(parts.button, movedBy: distance, with: mover)
        #expect((action.control == nil) == (distance > 0))
    }

    /// The focus moves by itself, while people wait.
    ///
    /// - Parameter mover: What moves it.
    /// - Throws: An error if the test ends too early, or if the page does not appear.
    @Test(arguments: [FocusMover.switchControl, .system])
    func overlooksAFocusThatMovesByItself(with mover: FocusMover) async throws {
        let page = try await pageAfterPress()
        try await page.focus(parts.button, movedBy: 100, with: mover)
        #expect(action.control === parts.button)
    }

    /// Opens a page and uses its button.
    ///
    /// - Returns: The page.
    /// - Throws: An error if the test ends too early, or if the page does not appear.
    private func pageAfterPress() async throws -> OpenPage {
        let page = OpenPage(AnswerPage(structure: .stack, isUnprompted: false, parts: parts))
        try await page.waitUntilItRests(with: parts.button)
        action.begin(at: parts.button)
        return page
    }
}
