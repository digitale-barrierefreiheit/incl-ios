/// The few symbols that nearly everybody knows, so that they may stand without a word.
public enum DbfIconButtonSymbol: CaseIterable, Sendable {
    /// Closes a dialog or a notice.
    case close

    /// Opens the search.
    case search

    /// Prints what the screen shows.
    case print

    /// The symbol of the design system.
    var icon: DbfIcon {
        switch self {
        case .close: .close
        case .search: .search
        case .print: .print
        }
    }
}
