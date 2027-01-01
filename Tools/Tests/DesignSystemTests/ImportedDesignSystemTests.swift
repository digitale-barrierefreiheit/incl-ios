import Foundation
import Testing

@testable import DesignSystem

/// The library has the values that the design system has now.
struct ImportedDesignSystemTests {
    /// The folder of the library.
    private static let library = URL(filePath: #filePath, directoryHint: .notDirectory)
        .deletingLastPathComponent().appending(path: "../../..").standardizedFileURL

    /// The folder of the design system beside the library.
    private static let designSystem = library.appending(path: "../design-system").standardizedFileURL

    /// Reads a file of the library or the design system.
    ///
    /// - Parameter url: Where the file is.
    /// - Returns: What stands in it.
    /// - Throws: An error if the file is missing.
    private func text(at url: URL) throws -> String {
        try String(contentsOf: url, encoding: .utf8)
    }

    /// Nothing has changed since the last import.
    ///
    /// If this fails, run `Scripts/import-design-system.sh`.
    ///
    /// - Throws: An error if a file is missing.
    @Test func isUpToDate() throws {
        let folders = try DesignSystemImport(from: Self.designSystem, into: Self.library).folders()
        for (folder, files) in folders {
            for (name, content) in files {
                let file = Self.library.appending(path: "\(folder)/\(name)")
                #expect(try text(at: file) == content, "\(folder)/\(name)")
            }
        }
    }

    /// All numbers that the design system itself writes for iOS have the same names and values here.
    ///
    /// - Parameters:
    ///   - family: The enumeration that holds the numbers, both here and there.
    ///   - count: How many of them there are at least.
    /// - Throws: An error if a file is missing.
    @Test(arguments: [("Sizes", 50), ("Icon", 3), ("Tint", 2), ("Layout", 4), ("Ring", 1)])
    func matchesTheNumbersOfTheDesignSystem(family: String, count: Int) throws {
        let original = try text(
            at: Self.designSystem.appending(path: "packages/tokens/swift/DbfTokens.swift")
        )
        let generated = try text(
            at: Self.library.appending(path: "Sources/DbfDesign/Generated/\(family).swift")
        )
        let numbers = original.components(separatedBy: "public enum ").first { $0.hasPrefix("\(family) {") }
        let constants = numbers?.matches(of: /static let \w+: \[?\w+\]? = [\[\], \d.]+/).map(\.output) ?? []
        #expect(constants.count >= count)
        for constant in constants {
            #expect(generated.contains("public \(constant)\n"), "\(constant)")
        }
    }

    /// All colors that the design system itself writes for iOS have names here, too.
    ///
    /// - Parameter family: The enumeration that holds the colors, both here and there.
    /// - Throws: An error if a file is missing.
    @Test(arguments: [
        "Colors", "LightRoles", "DarkRoles", "LightRolesMoreContrast", "DarkRolesMoreContrast",
    ])
    func matchesTheColorsOfTheDesignSystem(family: String) throws {
        let original = try text(
            at: Self.designSystem.appending(path: "packages/tokens/swift/DbfTokens.swift")
        )
        let generated = try text(
            at: Self.library.appending(path: "Sources/DbfDesign/Generated/\(family).swift")
        )
        let colors = original.components(separatedBy: "public enum ").first { $0.hasPrefix("\(family) {") }
        let names = colors?.matches(of: /static let (\w+) = Color/).map(\.output.1) ?? []
        #expect(names.count > 50)
        for name in names {
            #expect(generated.contains("public static let \(name) = "), "\(name)")
        }
    }
}
