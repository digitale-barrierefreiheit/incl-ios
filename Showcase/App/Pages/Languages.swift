import DbfUI
import SwiftUI

/// The languages from which people choose.
enum Languages {
    /// All of them, in the order of the alphabet.
    static let all: [DbfSelectionList<String>.Option] = [
        "Arabisch", "Bulgarisch", "Dänisch", "Deutsch", "Deutsche Gebärdensprache", "Englisch", "Estnisch",
        "Finnisch", "Französisch", "Griechisch", "Irisch", "Italienisch", "Kroatisch", "Lettisch",
        "Litauisch", "Maltesisch", "Niederländisch", "Polnisch", "Portugiesisch", "Rumänisch", "Russisch",
        "Schwedisch", "Slowakisch", "Slowenisch", "Spanisch", "Tschechisch", "Türkisch", "Ukrainisch",
        "Ungarisch",
    ].map { .init($0, LocalizedStringResource(stringLiteral: $0), synonyms: furtherNames[$0] ?? []) }

    /// What some people call a language.
    private static let furtherNames = [
        "Deutsche Gebärdensprache": ["DGS"], "Irisch": ["Gälisch"], "Niederländisch": ["Holländisch"],
    ]

    /// Names a number of languages.
    ///
    /// - Parameter number: How many languages they are.
    /// - Returns: The words.
    static func count(of number: Int) -> LocalizedStringResource {
        number == 1 ? "1 Sprache" : "\(number) Sprachen"
    }
}
