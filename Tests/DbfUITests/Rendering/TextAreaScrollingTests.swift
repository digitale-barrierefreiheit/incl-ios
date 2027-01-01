import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// A finger on a text area moves the page, because the text area shows all of its text.
@MainActor
struct TextAreaScrollingTests {
    /// The text area leaves the finger to the page, whether its text needs less room than it has or more.
    ///
    /// - Parameters:
    ///   - textSize: The text size that people have chosen.
    ///   - text: What they have written.
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test(arguments: DynamicTypeSize.allCases, ["Eins", String(repeating: "Guten Tag ", count: 20)])
    func leavesTheFingerToThePage(textSize: DynamicTypeSize, text: String) async throws {
        let place = Place()
        let area = DbfTextArea("Deine Nachricht", text: .constant(text)).marked(as: place)
        let page = OpenPage(ScrollView { area }.dynamicTypeSize(textSize))
        try await page.waitUntilItRests(with: place)
        let input = try #require(page.textView)
        #expect(!input.panGestureRecognizer.isEnabled)
    }

    /// It still does so when anything has changed meanwhile.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func keepsLeavingTheFingerToThePage() async throws {
        let message = Message()
        let place = Place()
        let page = OpenPage(ScrollView { MessageArea(message: message).marked(as: place) })
        for change in Message.changes {
            try await page.waitUntilItRests(with: place)
            change(message)
            try await page.waitUntilItRests(with: place)
            let input = try #require(page.textView)
            #expect(!input.panGestureRecognizer.isEnabled)
        }
    }
}
