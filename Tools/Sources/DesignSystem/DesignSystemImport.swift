import Foundation

/// Brings tokens, symbols and the ring of the logo from the design system into the library.
public struct DesignSystemImport {
    /// The folder of the design system.
    private let designSystem: URL

    /// The folder of the library.
    private let library: URL

    /// Prepares an import.
    ///
    /// - Parameters:
    ///   - designSystem: The folder of the design system.
    ///   - library: The folder of the library.
    public init(from designSystem: URL, into library: URL) {
        self.designSystem = designSystem
        self.library = library
    }

    /// Replaces the folders of the library that come from the design system.
    ///
    /// - Throws: An error if a source is missing or a file cannot be written.
    public func run() throws {
        for (path, files) in try folders() {
            try Folder(url: library.appending(path: path)).replaceContents(with: files)
        }
    }

    /// Prepares all folders that the import writes.
    ///
    /// - Returns: The files of each folder and what stands in them, by their paths.
    /// - Throws: An error if a source is missing.
    func folders() throws -> [String: [String: String]] {
        let symbols = try SymbolManifest(
            contentsOf: designSystem.appending(path: "packages/icons/icons.json")
        )
        return [
            "Sources/DbfDesign/Generated": try sources(with: symbols),
            "Sources/DbfDesign/Resources/Symbols.xcassets": symbols.catalog.files,
            "Sources/DbfDesign/Resources/SymbolsLicense": [
                "tabler-icons.txt": try text(at: "packages/icons/LICENSES/tabler-icons.txt")
            ],
            "Sources/DbfUI/Resources/Motifs.xcassets": try motifs().files,
        ]
    }

    /// Writes the Swift files with tokens, roles and symbols, which the formatter leaves alone.
    ///
    /// - Parameter symbols: The list of symbols.
    /// - Returns: The files and what stands in them, by their names.
    /// - Throws: An error if a file with tokens is missing.
    private func sources(with symbols: SymbolManifest) throws -> [String: String] {
        let primitives = try ["color", "icon", "motion", "shape", "space", "typography"]
            .flatMap { name in try tokens("primitive/\(name)") }
        var files = [
            "DbfColorRole.swift": ColorRoleFile(tokens: try tokens("semantic/light")).source,
            "DbfIcon.swift": symbols.source,
            "Ring.swift": GoalRingFile(tokens: try tokens("primitive/ring")).source,
            ".swift-format-ignore": "*\n",
        ]
        for family in [.colors] + TokenFamily.measures {
            files["\(family.name).swift"] = family.source(from: primitives)
        }
        for set in RoleSet.all {
            files["\(set.family.name).swift"] = set.family.source(from: try roles(of: set))
        }
        return files
    }

    /// Reads the roles of a set.
    ///
    /// For more contrast, the design system names only those that change.
    ///
    /// - Parameter set: The set.
    /// - Returns: The tokens of all roles.
    /// - Throws: An error if a file with tokens is missing.
    private func roles(of set: RoleSet) throws -> [DesignToken] {
        let roles = try tokens("semantic/\(set.mode)")
        guard set.hasMoreContrast else { return roles }
        return roles.changed(by: try tokens("semantic/\(set.mode)-more-contrast"))
    }

    /// Reads a file with tokens.
    ///
    /// - Parameter name: The folder and the name of the file, such as `semantic/dark`.
    /// - Returns: The tokens.
    /// - Throws: An error if the file is missing.
    private func tokens(_ name: String) throws -> [DesignToken] {
        try TokenFile(contentsOf: designSystem.appending(path: "tokens/\(name).tokens.json")).tokens
    }

    /// Takes over the ring of the logo, which the loading button shows.
    ///
    /// - Returns: The catalog with the ring.
    /// - Throws: An error if the drawing is missing.
    private func motifs() throws -> AssetCatalog {
        var catalog = AssetCatalog()
        catalog.add("ring-outer", svg: try text(at: "packages/css/motifs/ring-outer.svg"))
        return catalog
    }

    /// Reads a file of the design system.
    ///
    /// - Parameter path: Where the file is in the design system.
    /// - Returns: What stands in it.
    /// - Throws: An error if the file is missing.
    private func text(at path: String) throws -> String {
        try String(contentsOf: designSystem.appending(path: path), encoding: .utf8)
    }
}
