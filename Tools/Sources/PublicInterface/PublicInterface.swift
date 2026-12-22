import Foundation
import SwiftParser
import SwiftSyntax

/// Everything that Swift code offers to those who import it, written in one way so that it can be compared.
public struct PublicInterface {
    /// The types and their members, such as `DbfButton.init(_ title: LocalizedStringKey)`.
    public let declarations: Set<String>

    /// What the types are, such as `DbfButton: View`.
    public let conformances: Set<String>

    /// Reads code.
    ///
    /// - Parameter sources: The content of files or samples.
    public init(sources: [String]) {
        let entries = sources.flatMap { source in
            Parser.parse(source: source).statements.flatMap { statement in
                DeclarationReader(scope: "").entries(of: statement.item)
            }
        }
        declarations = Set(entries.filter { !$0.isConformance }.map(\.text))
        conformances = Set(entries.filter(\.isConformance).map(\.text))
    }

    /// Reads all files of a module.
    ///
    /// - Parameter folder: The folder of the module.
    /// - Throws: An error if a file cannot be read.
    public init(module folder: URL) throws {
        let files = FileManager.default.enumerator(at: folder, includingPropertiesForKeys: nil)
        let sources = files?.compactMap { $0 as? URL }.filter { $0.pathExtension == "swift" }
        self.init(sources: try (sources ?? []).map { try String(contentsOf: $0, encoding: .utf8) })
    }
}
