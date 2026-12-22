import SwiftUI

/// What stands on a toggle button or on a segment.
struct ChoiceWords {
    /// The words.
    let title: LocalizedStringKey

    /// The symbol before the words.
    var icon: DbfIcon?

    /// Whether only the symbol is visible.
    ///
    /// VoiceOver reads the words all the same.
    var isLabelHidden = false

    /// Whether the check mark stays away.
    var isCheckMarkHidden = false

    /// Whether a check mark says that the control is on.
    ///
    /// Beside a symbol, the color alone says so.
    var hasCheckMark: Bool {
        icon == nil && !isCheckMarkHidden
    }

    /// Whether the symbol stands alone.
    var isSymbolAlone: Bool {
        icon != nil && isLabelHidden
    }
}
