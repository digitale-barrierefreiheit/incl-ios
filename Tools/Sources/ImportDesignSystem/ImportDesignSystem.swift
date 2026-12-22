import DesignSystem
import Foundation

/// The command that brings in the design system anew after it has changed.
@main
enum ImportDesignSystem {
    /// Imports from the folder that the first argument names, by default the one beside the library.
    ///
    /// - Throws: An error if a source is missing or a file cannot be written.
    static func main() throws {
        let library = URL(filePath: FileManager.default.currentDirectoryPath, directoryHint: .isDirectory)
        let designSystem = CommandLine.arguments.dropFirst().first ?? "../design-system"
        try DesignSystemImport(from: URL(filePath: designSystem, relativeTo: library), into: library).run()
    }
}
