import Foundation

/// The list of all symbols with their drawings.
struct SymbolManifest: Decodable {
    /// The symbols that authors may use.
    let icons: [Symbol]

    /// The marks that only controls draw.
    let marks: [Symbol]

    /// Opens the list.
    ///
    /// - Parameter url: Where the list is.
    /// - Throws: An error if the list is missing or has another structure.
    init(contentsOf url: URL) throws {
        self = try JSONDecoder().decode(SymbolManifest.self, from: Data(contentsOf: url))
    }

    /// The enumeration of all symbols in Swift.
    var source: String {
        """
        /// A symbol of the design system, named after what it means.
        public enum DbfIcon: String, CaseIterable, Sendable {
        \(icons.map(\.declaration).joined(separator: "\n"))}

        """
    }

    /// The drawings of all symbols and marks.
    var catalog: AssetCatalog {
        var drawings = AssetCatalog()
        for symbol in icons + marks {
            drawings.add(symbol.name, svg: symbol.svg, isMirrored: symbol.isMirrored == true)
        }
        return drawings
    }
}
