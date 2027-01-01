import SwiftUI

/// What stands in a field in which people do not write but choose.
struct ChosenAnswer: View {
    /// The names of what people have chosen.
    let names: [Text]

    /// The symbol for what the field opens.
    let symbol: DbfIcon

    /// Whether people can use the field.
    @Environment(\.isEnabled) private var isEnabled

    /// Whether the words need the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the words and the symbol.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The names at the start of the field, or a request to choose, and the symbol at its end.
    var body: some View {
        arrangement {
            ChosenNames(names: names.isEmpty ? [Text(verbatim: Words.pleaseChoose)] : names)
                .withoutLinks(in: color)
                .frame(maxWidth: .infinity, alignment: .leading)
            DbfSymbol(symbol)
        }
    }

    /// The color of the words, which step back as long as nothing is chosen.
    private var color: DbfColorRole {
        guard isEnabled else { return .textDisabled }
        return names.isEmpty ? .textMuted : .text
    }

    /// The symbol beside the words, or below them where a line has little room.
    private var arrangement: AnyLayout {
        .symbolAtEnd(isRoomScarce: isRoomScarce, gap: gap)
    }
}
