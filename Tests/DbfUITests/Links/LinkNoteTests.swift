import Foundation
import Testing

@testable import DbfUI

/// People know what awaits them behind a link.
struct LinkNoteTests {
    /// Only addresses of the web open in the browser.
    ///
    /// - Parameters:
    ///   - address: Where the link leads.
    ///   - opensInBrowser: Whether the link leaves the app for the browser.
    /// - Throws: An error if the address is none.
    @Test(arguments: [
        ("https://digitale-barrierefreiheit.org", true),
        ("HTTP://example.org", true),
        ("mailto:kontakt@example.org", false),
        ("tel:+4930123456", false),
    ])
    func knowsTheWeb(address: String, opensInBrowser: Bool) throws {
        let destination = try #require(URL(string: address))
        let notes = LinkNote.notes(on: destination, isSignInRequired: false)
        #expect(notes == (opensInBrowser ? [.opensInBrowser] : []))
    }

    /// The note about signing in comes last.
    ///
    /// - Throws: An error if the address is none.
    @Test func putsSigningInLast() throws {
        let destination = try #require(URL(string: "https://example.org"))
        #expect(LinkNote.notes(on: destination, isSignInRequired: true) == [.opensInBrowser, .needsSignIn])
    }
}
