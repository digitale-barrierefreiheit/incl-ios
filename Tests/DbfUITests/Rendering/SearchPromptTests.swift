import DbfDesign
import SwiftUI
import Testing
import UIKit

@testable import DbfUI

/// People can read what the search in a long list is for.
@MainActor
struct SearchPromptTests {
    /// The prompt has the color of prompts in both modes, because the gray of the system is too pale.
    ///
    /// - Throws: An error if the page has no search.
    @Test func colorsThePrompt() async throws {
        let place = Place()
        let page = OpenPage(NavigationStack { list(at: place) })
        try await page.waitUntilItRests(with: place)
        let prompt = try #require(page.searchField?.attributedPlaceholder)
        let color = prompt.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor
        #expect(prompt.string == "Sprache suchen")
        for mode in [UIUserInterfaceStyle.light, .dark].map(UITraitCollection.init(userInterfaceStyle:)) {
            #expect(color?.resolvedColor(with: mode) == UIColor(.textMuted).resolvedColor(with: mode))
        }
    }

    /// Creates the page on which people search in the languages.
    ///
    /// - Parameter place: What the test knows the page by.
    /// - Returns: The page.
    private func list(at place: Place) -> some View {
        SelectionPage(
            question: Question(label: "Welche Sprachen kannst du?"),
            options: [DbfSelectionList<String>.Option("dan", "Dänisch"), .init("deu", "Deutsch")],
            selection: .constant([]),
            isSingle: false,
            searchLabel: "Sprache suchen",
            count: OptionCount { "\($0) Sprachen" }
        )
        .marked(as: place)
    }
}
