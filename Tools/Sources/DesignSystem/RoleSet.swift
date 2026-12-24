/// The colors of all roles in one mode, for everybody or for people who have asked for more contrast.
struct RoleSet {
    /// Every set that the design system has.
    static let all = [false, true].flatMap { hasMoreContrast in
        ["light", "dark"].map { RoleSet(mode: $0, hasMoreContrast: hasMoreContrast) }
    }

    /// The mode, as the design system calls it: `light` or `dark`.
    let mode: String

    /// Whether the colors are for people who have asked for more contrast.
    let hasMoreContrast: Bool

    /// The property of a role that holds its color in the set.
    var property: String {
        hasMoreContrast ? "\(mode)WithMoreContrast" : mode
    }

    /// When people see the colors, as a part of a sentence.
    var occasion: String {
        "in \(mode) mode\(hasMoreContrast ? " with more contrast" : "")"
    }

    /// The enumeration that holds the colors.
    var family: TokenFamily {
        TokenFamily(
            name: "\(mode.capitalized)Roles\(hasMoreContrast ? "MoreContrast" : "")",
            purpose: "The colors \(occasion), named after what they are for.",
            type: nil,
            groups: [.unnamed("color", "role")]
        )
    }
}
