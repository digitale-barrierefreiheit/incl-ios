/// The colors of a title that opens something, in one of its states.
struct DisclosurePalette: Equatable {
    /// The color of the words.
    let title: DbfColorRole

    /// The color of the symbol at the end of the row.
    let sign: DbfColorRole

    /// The color behind both.
    let fill: Paint
}

/// The colors of titles at each place.
extension DisclosurePlace {
    /// The colors of a title.
    ///
    /// In an accordion, the title is the heading of its section and keeps the color of headings.
    ///
    /// - Parameter isTouched: Whether a finger or a pointer is on the title.
    /// - Returns: The colors.
    func palette(isTouched: Bool) -> DisclosurePalette {
        let sign = isTouched ? DbfColorRole.linkHover : .link
        return DisclosurePalette(
            title: self == .accordion ? .heading : sign,
            sign: sign,
            fill: isTouched ? Paint(.link, opacity: DbfTokens.Tint.hover) : .clear
        )
    }
}
