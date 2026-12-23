import Observation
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

/// A message that people write.
@MainActor
@Observable
private final class Message {
    /// What may change while a text area shows the message: its length, whether people can write, and how
    /// large the letters are.
    static let changes: [@MainActor (Message) -> Void] = [
        { $0.text += "\nZwei" },
        { $0.isSent = true },
        { $0.isSent = false },
        { $0.textSize = .accessibility3 },
    ]

    /// The text.
    var text = "Eins"

    /// Whether the message is on its way, so that nobody can change it.
    var isSent = false

    /// The text size that people have chosen.
    var textSize = DynamicTypeSize.large
}

/// The text area for a message.
private struct MessageArea: View {
    /// The message.
    @Bindable var message: Message

    /// The text area as its message wants it.
    var body: some View {
        DbfTextArea("Deine Nachricht", text: $message.text, hint: "Schreib uns, worum es geht.")
            .disabled(message.isSent)
            .dynamicTypeSize(message.textSize)
    }
}
