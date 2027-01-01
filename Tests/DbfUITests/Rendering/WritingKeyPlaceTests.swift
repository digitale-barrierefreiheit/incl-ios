import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// In a form, the tab key of a connected keyboard leads out of a text area.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct WritingKeyPlaceTests {
    /// What people have written.
    private let form = WrittenForm()

    /// The key leads over fields that nobody can use now, and from the last field to the first.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func leadsToTheFieldsAround() async throws {
        let page = try await openForm()
        let area = try #require(page.textView)
        let fields = FieldsOnPage(around: area)
        let name = fields.field(before: area) as? UITextField
        let mail = fields.field(after: area) as? UITextField
        #expect(name?.text == "Kim")
        #expect(mail?.text == "kim@example.org")
        #expect(try fields.field(after: #require(mail)) === name)
        #expect(try fields.field(before: #require(name)) === mail)
    }

    /// The text area takes the key as soon as people write there, and leads them out of it.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func takesTheKeyOnlyInTheTextArea() async throws {
        let page = try await openForm()
        let area = try #require(page.textView)
        #expect(!area.takesTheTabKey)
        area.becomeFirstResponder()
        try await Task.sleep(for: .milliseconds(200))
        #expect(area.takesTheTabKey)
        area.goToNextField()
        #expect(!area.isFirstResponder)
    }

    /// Fields side by side follow each other in the direction in which people read.
    ///
    /// - Parameter direction: The direction.
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test(arguments: LayoutDirection.allCases)
    func leadsInTheDirectionOfThePage(direction: LayoutDirection) async throws {
        let place = Place()
        let page = OpenPage(FieldsInALine(form: form, area: place).environment(\.layoutDirection, direction))
        try await page.waitUntilItRests(with: place)
        let area = try #require(page.textView)
        #expect((FieldsOnPage(around: area).field(after: area) as? UITextField)?.text == "Kim")
        #expect((FieldsOnPage(around: area).field(before: area) as? UITextField)?.text == "kim@example.org")
    }

    /// Opens the form and waits until it stands still.
    ///
    /// - Returns: The page with the form.
    /// - Throws: An error if the test ends too early, or if the text area does not appear.
    private func openForm() async throws -> OpenPage {
        let place = Place()
        let page = OpenPage(ScrollView { FormWithTextArea(form: form, area: place) })
        try await page.waitUntilItRests(with: place)
        return page
    }
}
