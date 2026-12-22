import Foundation

/// A piece of a running text: a link, or the words between two links.
struct LinkedPiece: Equatable {
    /// The words with their marks.
    let words: AttributedString

    /// What people should know before they follow the link.
    let notes: [LinkNote]
}

/// The pieces of a running text.
extension AttributedString {
    /// The text cut at its links, so that a symbol can stand right behind each of them.
    var linkedPieces: [LinkedPiece] {
        runs[\.link].map { link, range in
            LinkedPiece(
                words: AttributedString(self[range]),
                notes: link.map { LinkNote.notes(on: $0, isSignInRequired: false) } ?? []
            )
        }
    }
}
