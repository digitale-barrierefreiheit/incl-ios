/// Tokens that become the constants of one enumeration, such as all sizes.
struct TokenFamily {
    /// A group of tokens that belongs to a family.
    struct Group {
        /// The names of the design system that lead to the tokens, such as `text` and `size`.
        let path: [String]

        /// Whether the constants carry the names of the group, too.
        let isNamed: Bool

        /// Refers to a group whose names lead the names of its constants, such as `textSizeBody`.
        ///
        /// - Parameter path: The names that lead to the tokens.
        /// - Returns: The group.
        static func named(_ path: String...) -> Group {
            Group(path: path, isNamed: true)
        }

        /// Refers to a group whose constants carry only their own names, such as `semibold`.
        ///
        /// - Parameter path: The names that lead to the tokens.
        /// - Returns: The group.
        static func unnamed(_ path: String...) -> Group {
            Group(path: path, isNamed: false)
        }
    }

    /// The name of the enumeration.
    let name: String

    /// What its constants have in common.
    let purpose: String

    /// The type of its constants, if Swift does not find it out by itself.
    let type: String?

    /// What its constants measure.
    var measure = Measure.anything

    /// The groups whose tokens belong to the family.
    let groups: [Group]

    /// Writes the enumeration in Swift.
    ///
    /// - Parameter tokens: All tokens of the design system.
    /// - Returns: The content of a file.
    func source(from tokens: [DesignToken]) -> String {
        let constants = groups.flatMap { group in
            tokens.filter { $0.path.starts(with: group.path) }.compactMap { constant(for: $0, in: group) }
        }
        return """
            import SwiftUI

            /// Written by `Scripts/import-design-system.sh` from the tokens of the design system.
            extension DbfTokens {
            \(DocComment(purpose).source(indentation: "    "))    public enum \(name) {
            \(constants.joined(separator: "\n"))    }
            }

            """
    }

    /// Writes the constant for a token.
    ///
    /// - Parameters:
    ///   - token: The token.
    ///   - group: The group to which it belongs.
    /// - Returns: The constant, or nothing if apps do not need the token.
    private func constant(for token: DesignToken, in group: Group) -> String? {
        guard token.isForApps, measure.suits(token.value), let value = SwiftValue(token.value) else {
            return nil
        }
        let path = group.isNamed ? token.path : Array(token.path.dropFirst(group.path.count))
        let annotation = type.map { ": \($0)" } ?? ""
        let comment = DocComment(token.purpose, "Token `\(token.path.joined(separator: "."))`.")
        return comment.source(indentation: "        ")
            + "        public static let \(SwiftName(path))\(annotation) = \(value)\n"
    }
}
