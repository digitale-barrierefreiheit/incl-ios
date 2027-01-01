import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// In a text area, the return key of a connected keyboard does what it does in every text of UIKit.
@MainActor
@Suite(.timeLimit(.minutes(1)))
struct ReturnKeyTests {
    /// What people have written.
    private let form = WrittenForm()

    /// The place of the text.
    private let place = Place()

    /// The text stays open without a gap, in which the next letters would get lost, and the form stays here.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func keepsTheTextOpen() async throws {
        let page = OpenPage(ScrollView { FormWithTextArea(form: form, area: place) }.onSubmit(send))
        let area = try await openText(on: page)
        var hasClosed = false
        let hearing = NotificationCenter.default
            .publisher(for: UITextView.textDidEndEditingNotification, object: area)
            .sink { _ in hasClosed = true }
        area.press(ReturnKey())
        try await page.waitUntilItRests(with: place)
        hearing.cancel()
        #expect(!hasClosed)
        #expect(area.isFirstResponder)
        #expect(!form.isSent)
    }

    /// People can write while the key is down, such as a new line.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text area.
    @Test func writesWhileTheKeyIsDown() async throws {
        let page = OpenPage(ScrollView { FormWithTextArea(form: form, area: place) })
        let area = try await openText(on: page)
        area.press(ReturnKey()) { area.insertText("\n") }
        try await page.waitUntilItRests(with: place)
        #expect(form.message == "Eins-Zwei\n")
    }

    /// In every other text of an app, the keys still do what SwiftUI intends: this one sends the form.
    ///
    /// If SwiftUI ever stops doing so, the library no longer has to change anything in its own.
    ///
    /// - Throws: An error if the test ends too early, or if there is no text.
    @Test func leavesEveryOtherTextAsItIs() async throws {
        let otherPlace = Place()
        let texts = VStack {
            DbfTextArea("Deine Nachricht", text: Bindable(form).message).marked(as: place)
            TextField(text: Bindable(form).note, axis: .vertical) { Text(verbatim: "Notiz") }
                .marked(as: otherPlace)
        }
        let page = OpenPage(texts.onSubmit(send))
        _ = try await openText(on: page)
        let other = try #require(otherPlace.textView)
        other.becomeFirstResponder()
        #expect(!other.takesTheTabKey)
        other.press(ReturnKey())
        try await page.waitUntilItRests(with: otherPlace)
        #expect(!other.isFirstResponder)
        #expect(form.isSent)
    }

    /// Sends the form.
    private func send() {
        form.isSent = true
    }

    /// Lets people write in the text area of a page.
    ///
    /// - Parameter page: The page.
    /// - Returns: The text view of the text area.
    /// - Throws: An error if the test ends too early, or if the page has no text area.
    private func openText(on page: OpenPage) async throws -> UITextView {
        try await page.waitUntilItRests(with: place)
        let area = try #require(place.textView)
        area.becomeFirstResponder()
        try await page.waitUntilItRests(with: place)
        return area
    }
}
