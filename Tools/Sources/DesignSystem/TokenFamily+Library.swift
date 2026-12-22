/// The families that the library has.
extension TokenFamily {
    /// The colors of the brand and the steps between light and dark, without a purpose.
    static let colors = TokenFamily(
        name: "Colors",
        purpose: "The colors from which the roles are made. Take a role instead wherever there is one.",
        type: nil,
        groups: [.unnamed("color")]
    )

    /// The roles of the colors in light mode.
    static let lightRoles = TokenFamily(
        name: "LightRoles",
        purpose: "The colors in light mode, named after what they are for.",
        type: nil,
        groups: [.unnamed("color", "role")]
    )

    /// The roles of the colors in dark mode.
    static let darkRoles = TokenFamily(
        name: "DarkRoles",
        purpose: "The colors in dark mode, named after what they are for.",
        type: nil,
        groups: [.unnamed("color", "role")]
    )

    /// All families except those of the colors.
    static let measures = [
        TokenFamily(
            name: "Sizes",
            purpose: "Lengths in points at the default text size.",
            type: "CGFloat",
            groups: [
                .named("radius"), .named("border"), .named("shadow"), .named("focus"), .named("space"),
                .named("layout"), .named("container"), .named("control"), .named("target"),
                .named("text", "size"), .named("text", "size-min"),
            ]
        ),
        TokenFamily(
            name: "Icon",
            purpose: "The sizes of symbols next to text, as multiples of its font size.",
            type: "CGFloat",
            groups: [.unnamed("icon")]
        ),
        TokenFamily(
            name: "Tint",
            purpose: "The shares of a color that a control mixes into its surface, as an opacity.",
            type: "Double",
            groups: [.unnamed("tint")]
        ),
        TokenFamily(
            name: "Weights",
            purpose: "How strong letters are, on the scale of OpenType fonts.",
            type: "CGFloat",
            groups: [.unnamed("font", "weight")]
        ),
        TokenFamily(
            name: "LineHeights",
            purpose: "The distances from line to line, as multiples of the font size.",
            type: "CGFloat",
            groups: [.unnamed("text", "line-height")]
        ),
        TokenFamily(
            name: "Tracking",
            purpose: "The room between letters, as a share of the font size.",
            type: "CGFloat",
            groups: [.unnamed("text", "tracking")]
        ),
        TokenFamily(
            name: "Measures",
            purpose: "How wide text may run, as multiples of its font size.",
            type: "CGFloat",
            groups: [.unnamed("text", "measure")]
        ),
        TokenFamily(
            name: "Motion",
            purpose: "How long motions take, in seconds, and the curves that they follow.",
            type: nil,
            groups: [.unnamed("motion", "duration"), .unnamed("motion", "easing")]
        ),
    ]
}
