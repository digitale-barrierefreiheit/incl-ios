import Foundation
import Testing

@testable import DbfUI

/// People see what a file is before they open it.
struct DbfFileTests {
    /// Germany, where a comma stands before the decimals.
    private let germany = Locale(identifier: "de_DE")

    /// The size is one that people can read at a glance: whole kilobytes, at least one, or megabytes.
    ///
    /// - Parameters:
    ///   - bytes: The size of the file.
    ///   - details: The details behind the words of the link.
    @Test(arguments: [
        (396_900, "(PDF,\u{00A0}388\u{202F}KB)"),
        (0, "(PDF,\u{00A0}1\u{202F}KB)"),
        (100, "(PDF,\u{00A0}1\u{202F}KB)"),
        (1_048_063, "(PDF,\u{00A0}1023\u{202F}KB)"),
        (1_048_300, "(PDF,\u{00A0}1,0\u{202F}MB)"),
        (5_767_168, "(PDF,\u{00A0}5,5\u{202F}MB)"),
    ])
    func describesSizes(bytes: Int, details: String) {
        #expect(DbfFile(format: "PDF", bytes: bytes).details(in: germany) == details)
    }

    /// A number is written as in the language of the app.
    @Test func followsTheLanguage() {
        let details = DbfFile(format: "ZIP", bytes: 5_767_168).details(in: Locale(identifier: "en_US"))
        #expect(details == "(ZIP,\u{00A0}5.5\u{202F}MB)")
    }
}
