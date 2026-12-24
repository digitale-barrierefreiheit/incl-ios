/// The colors that change with the ground below them.
extension DbfSurface {
    /// The roles that take the place of others on a calm surface: links are darker there, and secondary text
    /// is as strong as running text.
    ///
    /// The words of what people cannot use stay gray, or it would look as if they could.
    private static let rolesOnCalm: [DbfColorRole: DbfColorRole] = [
        .background: .surfaceCalm,
        .link: .calmLink,
        .linkHover: .calmLinkHover,
        .linkVisited: .calmLinkVisited,
        .textMuted: .text,
    ]

    /// The roles that take the place of others on an emphasis surface: texts and links are white there,
    /// buttons are light blue, and lines are a quiet blue.
    ///
    /// What people cannot use has gray words and no fill, whose pale gray would glare there.
    private static let rolesOnEmphasis: [DbfColorRole: DbfColorRole] = [
        .action: .emphasisAction,
        .actionHover: .emphasisActionHover,
        .background: .surfaceEmphasis,
        .border: .emphasisBorder,
        .borderControl: .emphasisLink,
        .borderDisabled: .emphasisBorder,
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
        .textDisabled: .emphasisTextDisabled,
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
}
