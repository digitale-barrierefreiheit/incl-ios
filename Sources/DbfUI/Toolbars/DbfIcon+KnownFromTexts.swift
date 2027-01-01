import DbfDesign

/// Symbols that need no word in a toolbar.
extension DbfIcon {
    /// Whether many people know the symbol from programs for texts, so that it may stand without a word.
    var isKnownFromTexts: Bool {
        switch self {
        case .undo, .redo, .heading, .subheading, .bold, .link, .list, .listNumbered, .search, .print: true
        default: false
        }
    }
}
