import SwiftSyntax

/// The access that a declaration gives to other modules.
extension DeclModifierListSyntax {
    /// Whether other modules see the declaration.
    var isPublic: Bool {
        contains { ["public", "open"].contains($0.name.text) }
    }

    /// The word `static` before a member that belongs to its type.
    var typeMember: String {
        contains { $0.name.text == "static" } ? "static " : ""
    }
}
