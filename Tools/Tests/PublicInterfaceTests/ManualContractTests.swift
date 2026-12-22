import Foundation
import Testing

@testable import PublicInterface

/// The manual of the design system is the contract for the library.
struct ManualContractTests {
    /// The folder of the library.
    private static let library = URL(filePath: #filePath, directoryHint: .notDirectory)
        .deletingLastPathComponent().appending(path: "../../..").standardizedFileURL

    /// What SwiftUI asks of every component, so that the manual does not mention it.
    private static let requirements = [
        ".var body: some View", ".func makeBody(configuration: Configuration)",
    ]

    /// Reads what the pages about components and the page about iOS apps say.
    ///
    /// - Returns: The interface in the manual.
    /// - Throws: An error if the design system does not lie beside the library.
    private func manual() throws -> PublicInterface {
        let manual = Self.library.appending(path: "../design-system/docs")
        let components = try FileManager.default
            .contentsOfDirectory(at: manual.appending(path: "komponenten"), includingPropertiesForKeys: nil)
            .filter { $0.pathExtension == "md" }
            .map { ManualPage(aboutComponent: try String(contentsOf: $0, encoding: .utf8)) }
        let apps = try String(contentsOf: manual.appending(path: "digital/ios.md"), encoding: .utf8)
        return PublicInterface(sources: (components + [ManualPage(aboutApps: apps)]).flatMap(\.samples))
    }

    /// Reads what a module offers.
    ///
    /// - Parameter name: The name of the module.
    /// - Returns: The interface of the module.
    /// - Throws: An error if a file cannot be read.
    private func module(_ name: String) throws -> PublicInterface {
        try PublicInterface(module: Self.library.appending(path: "Sources/\(name)"))
    }

    /// Whoever writes an app after the manual finds everything in the library.
    ///
    /// - Throws: An error if the manual or the library cannot be read.
    @Test func offersWhatTheManualPromises() throws {
        let manual = try manual()
        let modules = try [module("DbfUI"), module("DbfDesign")]
        #expect(manual.declarations.subtracting(modules.flatMap(\.declarations)).sorted() == [])
        #expect(manual.conformances.subtracting(modules.flatMap(\.conformances)).sorted() == [])
    }

    /// Components have no abilities that the manual does not explain.
    ///
    /// - Throws: An error if the manual or the library cannot be read.
    @Test func explainsEverythingInTheManual() throws {
        let unexplained = try module("DbfUI").declarations
            .subtracting(manual().declarations)
            .filter { !Self.requirements.contains(where: $0.contains) }
        #expect(unexplained.sorted() == [])
    }
}
