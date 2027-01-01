/// The enumeration of all color roles, which knows the color of each role in every set.
struct ColorRoleFile {
    /// The roles as the design system describes them for light mode.
    private let roles: [DesignToken]

    /// Selects the roles.
    ///
    /// - Parameter tokens: The tokens of light mode.
    init(tokens: [DesignToken]) {
        roles = tokens.filter { $0.isForApps && $0.path.starts(with: ["color", "role"]) }
    }

    /// Writes the enumeration in Swift.
    var source: String {
        """
        import SwiftUI

        /// What a color is for, such as text or the frame of a control.
        ///
        /// A role is a style like a color, for example in `foregroundStyle(_:)`. It takes the right color for
        /// light and dark mode, for more contrast and for the surface on which it is drawn.
        public enum DbfColorRole: CaseIterable, Sendable {
        \(roles.map(declaration).joined(separator: "\n"))}

        extension DbfColorRole {
        \(RoleSet.all.map(property).joined(separator: "\n"))}

        """
    }

    /// Writes the case for a role.
    ///
    /// - Parameter role: The token of the role.
    /// - Returns: The case with its doc comment.
    private func declaration(of role: DesignToken) -> String {
        DocComment(role.purpose, "Token `\(role.path.joined(separator: "."))`.").source(indentation: "    ")
            + "    case \(name(of: role))\n"
    }

    /// Writes the property that holds the color of each role in a set.
    ///
    /// - Parameter set: The set.
    /// - Returns: The property with its doc comment.
    private func property(for set: RoleSet) -> String {
        """
            /// The color of the role \(set.occasion).
            var \(set.property): Color {
                switch self {
        \(roles.map { mapping(of: $0, to: set.family.name) }.joined())        }
            }

        """
    }

    /// Writes which color a role has in a set.
    ///
    /// - Parameters:
    ///   - role: The token of the role.
    ///   - family: The enumeration with the colors of the set.
    /// - Returns: A line of a `switch`.
    private func mapping(of role: DesignToken, to family: String) -> String {
        "        case .\(name(of: role)): DbfTokens.\(family).\(name(of: role))\n"
    }

    /// The name of a role in Swift.
    ///
    /// - Parameter role: The token of the role.
    /// - Returns: Its name without the groups that hold it.
    private func name(of role: DesignToken) -> SwiftName {
        SwiftName(Array(role.path.dropFirst(2)))
    }
}
