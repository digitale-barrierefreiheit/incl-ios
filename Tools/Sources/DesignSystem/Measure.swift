/// What the constants of a family measure, because some groups of the design system hold more than one kind.
enum Measure {
    /// Lengths as well as shares and everything else.
    case anything

    /// Lengths with a unit, such as the margin inside a card.
    case lengths

    /// Shares of another length, such as the part of a width that a picture takes.
    case shares

    /// Tells whether a value belongs to what is measured.
    ///
    /// - Parameter value: The value of a token.
    /// - Returns: `true` if it does.
    func suits(_ value: TokenValue) -> Bool {
        switch (self, value) {
        case (.anything, _), (.lengths, .dimension), (.shares, .number): true
        default: false
        }
    }
}
