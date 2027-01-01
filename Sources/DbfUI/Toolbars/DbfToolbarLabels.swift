import DbfDesign

/// What the buttons of a toolbar show.
public enum DbfToolbarLabels: CaseIterable, Sendable {
    /// The word, and beside it the symbol if the button has one.
    case both

    /// Words alone.
    case words

    /// Symbols alone, as far as many people know them from programs for texts.
    ///
    /// All other buttons keep their word. An app explains the symbols in words, because an iPhone or iPad
    /// shows their names nowhere.
    case symbols

    /// Decides what a button shows.
    ///
    /// - Parameter words: The word and the symbol of the button.
    /// - Returns: What people see of them.
    func words(of words: ChoiceWords) -> ChoiceWords {
        var shown = words
        switch self {
        case .both: break
        case .words:
            shown.icon = nil
            shown.isLabelHidden = false
        case .symbols:
            shown.isLabelHidden = words.isLabelHidden || words.icon?.isKnownFromTexts == true
        }
        return shown
    }
}
