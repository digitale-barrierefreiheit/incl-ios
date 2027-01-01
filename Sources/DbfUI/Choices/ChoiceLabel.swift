import SwiftUI

/// The words on a toggle button, on a segment or on a button in a toolbar, with their symbol.
struct ChoiceLabel: View {
    /// What stands on the control.
    let words: ChoiceWords

    /// Whether the words need the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The symbol and the words, or one of them.
    var body: some View {
        if let icon = words.icon, words.isSymbolAlone {
            Label {
                Text(words.title)
            } icon: {
                DbfSymbol(icon)
            }
            .labelStyle(.iconOnly)
        } else if let icon = words.icon, !isRoomScarce {
            Label {
                Text(words.title)
            } icon: {
                DbfSymbol(icon)
            }
            .labelStyle(SymbolBesideWords(isSymbolLast: icon == .forward))
        } else {
            Text(words.title)
        }
    }
}
