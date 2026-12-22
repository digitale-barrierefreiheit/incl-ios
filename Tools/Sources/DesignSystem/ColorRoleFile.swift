/// The enumeration of all color roles, which knows the color of each role in both modes.
struct ColorRoleFile {
    /// The roles as the design system describes them for light mode.
    private let roles: [DesignToken]

    /// Selects the roles.
    ///
    /// - Parameter tokens: The tokens of light mode.
    init(tokens: [DesignToken]) {
        roles = tokens.filter { $0.path.starts(with: ["color", "role"]) }
    }

    /// Writes the enumeration in Swift.
    var source: String {
        """
        import SwiftUI

        /// What a color is for, such as text or the frame of a control.
        ///
        /// A role is a style like a color, for example in `foregroundStyle(_:)`. It takes the right color for
        /// light and dark mode and for the surface on which it is drawn.
        public enum DbfColorRole: CaseIterable, Sendable {
        \(roles.map(declaration).joined(separator: "\n"))}

        extension DbfColorRole {
            /// The color of the role in light mode.
            var light: Color {
                switch self {
        \(roles.map { mapping(of: $0, to: "LightRoles") }.joined())        }
            }

            /// The color of the role in dark mode.
            var dark: Color {
                switch self {
        \(roles.map { mapping(of: $0, to: "DarkRoles") }.joined())        }
            }
        }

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

    /// Writes which color a role has in a mode.
    ///
    /// - Parameters:
    ///   - role: The token of the role.
    ///   - family: The enumeration with the colors of the mode.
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
