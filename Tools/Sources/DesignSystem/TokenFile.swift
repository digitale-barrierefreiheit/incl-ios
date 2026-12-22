import Foundation

/// A file of the design system in which groups hold tokens and further groups.
public struct TokenFile {
    /// The key under which the design system keeps its own remarks on a token.
    private static let remarks = "org.digitale-barrierefreiheit"

    /// The outermost group.
    private let root: [String: Any]

    /// Opens a file.
    ///
    /// - Parameter url: Where the file is.
    /// - Throws: An error if the file is missing or not written in JSON.
    public init(contentsOf url: URL) throws {
        try self.init(json: Data(contentsOf: url))
    }

    /// Reads the content of a file.
    ///
    /// - Parameter json: The content.
    /// - Throws: An error if the content is not written in JSON.
    init(json: Data) throws {
        root = try JSONSerialization.jsonObject(with: json) as? [String: Any] ?? [:]
    }

    /// All tokens of the file in the order of their names, in which 50 stands before 100.
    public var tokens: [DesignToken] {
        tokens(in: root, at: [])
    }

    /// Collects the tokens of a group and of the groups in it.
    ///
    /// - Parameters:
    ///   - group: The group.
    ///   - path: The names that lead to the group.
    /// - Returns: The tokens.
    private func tokens(in group: [String: Any], at path: [String]) -> [DesignToken] {
        if let value = group["$value"] {
            return [
                DesignToken(
                    path: path,
                    value: TokenValue(json: value),
                    purpose: group["$description"] as? String,
                    isForWebsitesOnly: platforms(of: group) == ["web"]
                )
            ]
        }
        return group.keys
            .filter { !$0.hasPrefix("$") }
            .sorted { $0.compare($1, options: .numeric) == .orderedAscending }
            .flatMap { name in tokens(in: group[name] as? [String: Any] ?? [:], at: path + [name]) }
    }

    /// The platforms for which a token is meant.
    ///
    /// - Parameter token: The token as it stands in the file.
    /// - Returns: The names of the platforms, or nothing if the token is for all of them.
    private func platforms(of token: [String: Any]) -> [String]? {
        let extensions = token["$extensions"] as? [String: Any]
        let ownRemarks = extensions?[Self.remarks] as? [String: Any]
        return ownRemarks?["platforms"] as? [String]
    }
}
