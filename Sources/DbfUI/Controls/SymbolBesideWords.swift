import SwiftUI

/// Sets a symbol beside the words of a control.
struct SymbolBesideWords: LabelStyle {
    /// Draws the symbol and the words.
    ///
    /// - Parameter configuration: The symbol and the words.
    /// - Returns: Both of them.
    func makeBody(configuration: Configuration) -> some View {
        SymbolAndWords(label: configuration)
    }
}

/// A symbol and the words behind it.
private struct SymbolAndWords: View {
    /// The symbol and the words.
    let label: LabelStyleConfiguration

    /// Whether the words need the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room between the symbol and the words beside it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The room between the symbol and the words below it.
    @ScaledMetric(relativeTo: .body) private var smallGap = DbfTokens.Sizes.space1

    /// Both of them, of which VoiceOver reads only the words.
    var body: some View {
        arrangement {
            label.icon.accessibilityHidden(true)
            label.title
        }
    }

    /// The symbol before the words, or above them where a line has little room.
    private var arrangement: AnyLayout {
        isRoomScarce ? AnyLayout(VStackLayout(spacing: smallGap)) : AnyLayout(HStackLayout(spacing: gap))
    }
}
