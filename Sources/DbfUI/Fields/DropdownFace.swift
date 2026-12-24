import SwiftUI

/// What people see of a dropdown while its menu is closed.
struct DropdownFace: View {
    /// The name of the chosen possibility, if there is one.
    let chosen: Text?

    /// Whether the answer is wrong.
    let hasError: Bool

    /// Whether a pointer rests on the dropdown.
    let isUnderPointer: Bool

    /// Whether people can use the dropdown.
    @Environment(\.isEnabled) private var isEnabled

    /// Whether the words need the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the words and the symbol.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The words at the start of the field and the symbol of the system for such menus at its end.
    var body: some View {
        arrangement {
            (chosen ?? Text(verbatim: Words.pleaseChoose))
                .foregroundStyle(.dbf(color))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
            DbfSymbol(.expand)
        }
        .modifier(FieldMargins())
        .modifier(FieldFrame(hasError: hasError, isTouched: isUnderPointer))
    }

    /// The color of the words, which step back as long as nothing is chosen.
    private var color: DbfColorRole {
        guard isEnabled else { return .textDisabled }
        return chosen == nil ? .textMuted : .text
    }

    /// The symbol beside the words, or below them where a line has little room.
    private var arrangement: AnyLayout {
        .symbolAtEnd(isRoomScarce: isRoomScarce, gap: gap)
    }
}
