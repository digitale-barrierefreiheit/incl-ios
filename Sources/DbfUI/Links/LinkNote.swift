import SwiftUI

/// What people should know before they follow a link: a symbol shows it, and VoiceOver says it.
enum LinkNote: CaseIterable {
    /// The link leaves the app.
    case opensInBrowser

    /// The link leads into an area that opens only after signing in.
    case needsSignIn

    /// The symbol behind the words of the link.
    var symbol: Image {
        switch self {
        case .opensInBrowser: Image(dbf: .external)
        case .needsSignIn: Image(dbf: .protected)
        }
    }

    /// Adds the note to what VoiceOver says about the link.
    ///
    /// - Parameter link: The words of the link.
    /// - Returns: The words and the note.
    func spoken(after link: Text) -> Text {
        switch self {
        case .opensInBrowser: Words.opensInBrowser(link)
        case .needsSignIn: Words.needsSignIn(link)
        }
    }

    /// Finds the notes on a link.
    ///
    /// - Parameters:
    ///   - destination: Where the link leads. Only addresses of the web open in the browser.
    ///   - isSignInRequired: Whether people have to sign in there.
    /// - Returns: The notes in the order of their symbols.
    static func notes(on destination: URL, isSignInRequired: Bool) -> [LinkNote] {
        let findings: [LinkNote: Bool] = [
            .opensInBrowser: ["http", "https"].contains(destination.scheme?.lowercased()),
            .needsSignIn: isSignInRequired,
        ]
        return allCases.filter { findings[$0] == true }
    }
}
