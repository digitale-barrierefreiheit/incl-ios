import SwiftUI

/// The message about an error in a field or a group.
struct ErrorText: View {
    /// What is wrong, without the word „Fehler:“ before it.
    let message: String

    /// Whether the words need the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the symbol and the words beside it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The room between the symbol and the words below it.
    @ScaledMetric(relativeTo: .body) private var smallGap = DbfTokens.Sizes.space1

    /// The symbol for errors and the words, which are strong enough to stand out without their color.
    var body: some View {
        arrangement {
            DbfSymbol(.statusError)
            Text(verbatim: Words.error(message))
        }
        .dbfTextStyle(.label)
        .foregroundStyle(.dbf(.error))
    }

    /// The symbol before the words, or above them where a line has little room.
    private var arrangement: AnyLayout {
        isRoomScarce
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: smallGap))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline, spacing: gap))
    }
}
