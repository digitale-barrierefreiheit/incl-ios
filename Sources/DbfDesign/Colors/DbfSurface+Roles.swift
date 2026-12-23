/// The colors that change with the ground below them.
extension DbfSurface {
    /// The roles that take the place of others on a calm surface: links are darker there, and secondary text
    /// is as strong as running text.
    private static let rolesOnCalm: [DbfColorRole: DbfColorRole] = [
        .background: .surfaceCalm,
        .link: .calmLink,
        .linkHover: .calmLinkHover,
        .linkVisited: .calmLinkVisited,
        .textMuted: .text,
    ]

    /// The roles that take the place of others on an emphasis surface: texts and links are white there,
    /// buttons are light blue, and what people cannot use has no fill, on which white words would vanish.
    private static let rolesOnEmphasis: [DbfColorRole: DbfColorRole] = [
        .action: .emphasisAction,
        .actionHover: .emphasisActionHover,
        .background: .surfaceEmphasis,
        .border: .emphasisText,
        .borderControl: .emphasisLink,
        .focusInText: .emphasisFocusInText,
        .heading: .emphasisText,
        .link: .emphasisLink,
        .linkHover: .emphasisLink,
        .linkVisited: .emphasisLink,
        .marker: .emphasisMarker,
        .onAction: .emphasisOnAction,
        .onFocusInText: .emphasisOnFocusInText,
        .ornament: .emphasisOrnament,
        .ornamentText: .emphasisOrnament,
        .shadow: .emphasisShadow,
        .surfaceDisabled: .surfaceEmphasis,
        .text: .emphasisText,
        .textMuted: .emphasisText,
    ]

    /// Finds the role that stands in for another one on this surface.
    ///
    /// - Parameter role: The role that a view asks for.
    /// - Returns: The role whose color the view gets.
    func replacement(for role: DbfColorRole) -> DbfColorRole {
        switch self {
        case .page: role
        case .calm: Self.rolesOnCalm[role] ?? role
        case .emphasis: Self.rolesOnEmphasis[role] ?? role
        }
    }

    /// How strongly a role shows on this surface.
    ///
    /// Separators only shine through an emphasis surface, unless people have asked for more contrast.
    ///
    /// - Parameters:
    ///   - role: The role that a view asks for.
    ///   - appearance: How people look at it.
    /// - Returns: An opacity from 0 to 1.
    func opacity(of role: DbfColorRole, in appearance: Appearance) -> Double {
        self == .emphasis && role == .border && !appearance.hasMoreContrast ? 0.35 : 1
    }
}
