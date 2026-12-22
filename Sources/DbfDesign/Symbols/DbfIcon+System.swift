/// The meanings for which the system has a symbol.
extension DbfIcon {
    /// The SF Symbol for a meaning that people know from every app.
    ///
    /// Such meanings look the same in all apps. Only what is special about the design system has a drawing of
    /// its own, such as the types of notices and everything about accessibility.
    var systemName: String? {
        switch self {
        case .close: "xmark"
        case .search: "magnifyingglass"
        case .back: "chevron.backward"
        case .forward: "chevron.forward"
        case .expand: "chevron.up.chevron.down"
        case .external: "arrow.up.right.square"
        case .protected: "lock"
        case .print: "printer"
        default: nil
        }
    }
}
