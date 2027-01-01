import SwiftUI

/// What stands on a toggle button, on a segment or on a button in a toolbar.
struct ChoiceWords {
    /// The words.
    let title: LocalizedStringKey

    /// The symbol before the words.
    var icon: DbfIcon?

    /// Whether only the symbol is visible.
    ///
    /// VoiceOver reads the words all the same.
    var isLabelHidden = false

    /// Whether the app leaves the check mark out.
    var isCheckMarkHidden = false

    /// Whether the control can be on.
    ///
    /// One that only starts an action cannot, and never shows a check mark.
    var canBeOn = true

    /// Whether the symbol stands alone.
    var isSymbolAlone: Bool {
        icon != nil && isLabelHidden
    }

    /// Finds out whether a check mark says that the control is on.
    ///
    /// Beside a symbol, the color alone says so. Whoever has asked for more contrast sees the check mark also
    /// where the app leaves it out.
    ///
    /// - Parameter hasMoreContrast: Whether people have asked for more contrast.
    /// - Returns: `true` if there is one.
    func hasCheckMark(withMoreContrast hasMoreContrast: Bool) -> Bool {
        canBeOn && icon == nil && (hasMoreContrast || !isCheckMarkHidden)
    }
}
