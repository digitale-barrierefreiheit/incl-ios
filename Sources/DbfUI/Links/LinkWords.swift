import SwiftUI

/// The words of a link, underlined and followed by the symbols of its notes.
struct LinkWords: View {
    /// The words of the link.
    let words: Text

    /// What people should know before they follow the link.
    let notes: [LinkNote]

    /// The words.
    ///
    /// VoiceOver says the notes instead of the symbols.
    var body: some View {
        words.underline()
            .followed(by: notes)
            .accessibilityLabel(notes.reduce(words) { $1.spoken(after: $0) })
    }
}

/// Symbols behind words.
extension Text {
    /// A space that keeps the last word and the symbols in one line.
    private static let unbreakableSpace = "\u{00A0}"

    /// Sets the symbols of notes behind the words of a link.
    ///
    /// - Parameter notes: What people should know before they follow the link.
    /// - Returns: The words and the symbols. In a running text, VoiceOver says the notes instead of the
    ///   symbols.
    func followed(by notes: [LinkNote]) -> Text {
        notes.reduce(self) { words, note in
            let symbol = Text(note.symbol).accessibilityLabel(note.spoken(after: Text(verbatim: "")))
            return Text("\(words)\(Self.unbreakableSpace)\(symbol)")
        }
    }
}
