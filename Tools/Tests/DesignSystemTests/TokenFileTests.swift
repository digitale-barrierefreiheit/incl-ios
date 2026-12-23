import Foundation
import Testing

@testable import DesignSystem

/// The files of the design system are read token by token.
struct TokenFileTests {
    /// Reads tokens from text.
    ///
    /// - Parameter json: The content of a file.
    /// - Returns: The tokens in it.
    /// - Throws: An error if the text is not written in JSON.
    private func tokens(in json: String) throws -> [DesignToken] {
        try TokenFile(json: Data(json.utf8)).tokens
    }

    /// A token knows its groups, its value and what it is for.
    ///
    /// - Throws: An error if the text is not written in JSON.
    @Test func readsTokensInGroups() throws {
        let tokens = try tokens(
            in: """
                {
                  "color": {
                    "$description": "All colors.",
                    "blue": { "700": { "$value": "#11558e", "$description": "Links." } }
                  }
                }
                """
        )
        #expect(
            tokens == [
                DesignToken(path: ["color", "blue", "700"], value: .color("11558e"), purpose: "Links.")
            ]
        )
    }

    /// Steps stand in the order of their numbers, not of their letters.
    ///
    /// - Throws: An error if the text is not written in JSON.
    @Test func sortsStepsByTheirNumbers() throws {
        let tokens = try tokens(in: #"{ "blue": { "100": { "$value": 1 }, "50": { "$value": 2 } } }"#)
        #expect(tokens.map(\.path.last) == ["50", "100"])
    }

    /// What only websites need is marked, and apps do without it.
    ///
    /// - Throws: An error if the text is not written in JSON.
    @Test func recognizesTokensForWebsites() throws {
        let tokens = try tokens(
            in: """
                {
                  "gap": {
                    "$value": 2,
                    "$extensions": { "org.digitale-barrierefreiheit": { "platforms": ["web"] } }
                  }
                }
                """
        )
        #expect(tokens.first?.isForWebsitesOnly == true)
        #expect(tokens.first?.isForApps == false)
    }

    /// Every kind of value is recognized.
    ///
    /// - Parameters:
    ///   - json: The value in the file.
    ///   - expected: What the token stands for.
    /// - Throws: An error if the file cannot be read.
    @Test(arguments: [
        ("\"#1d71b8\"", TokenValue.color("1d71b8")),
        ("\"{color.brand.blue}\"", .reference(["color", "brand", "blue"])),
        ("{ \"value\": 1.5, \"unit\": \"rem\" }", .dimension(1.5, unit: "rem")),
        ("400", .number(400)),
        ("[0.2, 0, 0, 1]", .curve([0.2, 0, 0, 1])),
        ("[\"Inter\", \"Arial\"]", .words),
        ("\"cv05\"", .words),
    ])
    func readsValues(json: String, expected: TokenValue) throws {
        #expect(try tokens(in: "{ \"token\": { \"$value\": \(json) } }").first?.value == expected)
    }
}
