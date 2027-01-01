import Observation
import SwiftUI

@testable import DbfUI

/// A message that people write.
@MainActor
@Observable
final class Message {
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

    /// Whether the app leads people into the text.
    var isBeingWritten = false

    /// The text size that people have chosen.
    var textSize = DynamicTypeSize.large
}

/// The text area for a message.
struct MessageArea: View {
    /// The message.
    @Bindable var message: Message

    /// Whether people write in the text area now.
    @FocusState private var isFocused: Bool

    /// The text area as its message wants it.
    var body: some View {
        DbfTextArea("Deine Nachricht", text: $message.text, hint: "Schreib uns, worum es geht.")
            .focused($isFocused)
            .disabled(message.isSent)
            .dynamicTypeSize(message.textSize)
            .onChange(of: message.isBeingWritten) { isFocused = message.isBeingWritten }
    }
}
