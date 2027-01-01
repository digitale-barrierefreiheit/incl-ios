import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// Nobody gets into a text area that an app has disabled, not even with the tab key of an iPhone.
@MainActor
struct ClosedTextTests {
    /// What people write.
    private let message = Message()

    /// The place of the text area.
    private let place = Place()

    /// The text is open only as long as people can use the text area.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func isOpenOnlyWhilePeopleCanUseTheTextArea() async throws {
        let page = openedPage()
        for isSent in [false, true, false] {
            message.isSent = isSent
            try await page.waitUntilItRests(with: place)
            #expect(try #require(page.textView).isEditable == !isSent)
        }
    }

    /// The text is open as soon as an app that lets people use it again leads them there.
    ///
    /// The app takes a step of its own for that. SwiftUI mostly overlooks the focus if both happen in one,
    /// also with a field for a single line.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func opensBeforeAnAppLeadsPeopleIntoIt() async throws {
        message.isSent = true
        let page = openedPage()
        try await page.waitUntilItRests(with: place)
        message.isSent = false
        message.isBeingWritten = true
        try await page.waitUntilItRests(with: place)
        let text = try #require(page.textView)
        #expect(text.isFirstResponder)
        #expect(text.takesTheTabKey)
    }

    /// An app may also find out only right after the page has appeared that people can use the text area.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func opensAlthoughItHasBeenClosedJustBefore() async throws {
        message.isSent = true
        let page = openedPage()
        await Task.yield()
        message.isSent = false
        try await page.waitUntilItRests(with: place)
        #expect(try #require(page.textView).isEditable)
    }

    /// Opens a page with the text area.
    ///
    /// - Returns: The page.
    private func openedPage() -> OpenPage {
        OpenPage(ScrollView { MessageArea(message: message).marked(as: place) })
    }
}
