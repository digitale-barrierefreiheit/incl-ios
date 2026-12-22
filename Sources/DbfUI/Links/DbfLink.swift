import SwiftUI

/// A link that stands alone, such as an entry in a list.
///
/// For a link in a sentence, use ``DbfText``.
///
/// ```swift
/// DbfLink("Satzung", destination: url, file: DbfFile(format: "PDF", bytes: 396_900))
/// ```
///
/// A link to the web carries a symbol, and VoiceOver says that it opens in the browser.
public struct DbfLink: View {
    /// Where the link leads, in words that are clear without their surroundings.
    private let title: LocalizedStringKey

    /// The address of a website, a file, a mailbox (`mailto:`) or a phone (`tel:`).
    private let destination: URL

    /// The file at the address.
    private let file: DbfFile?

    /// Whether people have to sign in to see what the link leads to.
    private let isSignInRequired: Bool

    /// The language and the region of the app.
    @Environment(\.locale) private var locale

    /// Creates a link.
    ///
    /// - Parameters:
    ///   - title: Where the link leads, in words that are clear without their surroundings.
    ///   - destination: The address of a website, a file, a mailbox (`mailto:`) or a phone (`tel:`).
    ///   - file: The file at the address. Its format and its size stand behind the title.
    ///   - isSignInRequired: Whether people have to sign in to see what the link leads to.
    public init(
        _ title: LocalizedStringKey,
        destination: URL,
        file: DbfFile? = nil,
        isSignInRequired: Bool = false
    ) {
        self.title = title
        self.destination = destination
        self.file = file
        self.isSignInRequired = isSignInRequired
    }

    /// The link.
    ///
    /// People can tap anywhere in its row.
    public var body: some View {
        Link(destination: destination) {
            LinkWords(
                words: words,
                notes: LinkNote.notes(on: destination, isSignInRequired: isSignInRequired)
            )
        }
        .buttonStyle(LinkStyle())
        .accessibilityInputLabels([title])
    }

    /// The title, and behind it the details of the file.
    private var words: Text {
        guard let file else { return Text(title) }
        return Text("\(Text(title)) \(Text(verbatim: file.details(in: locale)))")
    }
}
