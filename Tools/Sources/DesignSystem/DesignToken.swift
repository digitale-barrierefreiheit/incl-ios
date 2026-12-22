/// A decision of the design system that all platforms share, such as a color or a distance.
public struct DesignToken: Equatable, Sendable {
    /// The names of the groups that hold the token, and its own, such as `color`, `blue` and `700`.
    public let path: [String]

    /// What the token stands for.
    public let value: TokenValue

    /// What the token is for, if the design system says so.
    public let purpose: String?

    /// Whether only websites need the token.
    public let isForWebsitesOnly: Bool

    /// Whether apps need the token, unlike one for websites or for paper.
    var isForApps: Bool {
        !isForWebsitesOnly && path.last?.hasPrefix("print-") != true
    }

    /// Describes a token.
    ///
    /// - Parameters:
    ///   - path: The names of its groups and its own.
    ///   - value: What it stands for.
    ///   - purpose: What it is for.
    ///   - isForWebsitesOnly: Whether only websites need it.
    public init(path: [String], value: TokenValue, purpose: String? = nil, isForWebsitesOnly: Bool = false) {
        self.path = path
        self.value = value
        self.purpose = purpose
        self.isForWebsitesOnly = isForWebsitesOnly
    }
}
