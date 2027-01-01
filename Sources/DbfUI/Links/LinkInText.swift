import Foundation

/// A link in a running text.
struct LinkInText: Equatable {
    /// Its words.
    let words: String

    /// Where it leads.
    let address: URL
}

/// The links of a running text.
extension AttributedString {
    /// All links of the text, from the first to the last.
    var links: [LinkInText] {
        runs[\.link].compactMap { address, range in
            address.map { LinkInText(words: String(self[range].characters), address: $0) }
        }
    }
}
