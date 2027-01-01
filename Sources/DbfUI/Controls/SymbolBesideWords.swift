import SwiftUI

/// Sets a symbol beside the words of a control.
struct SymbolBesideWords: LabelStyle {
    /// Whether the symbol stands behind the words, because it shows the way on.
    var isSymbolLast = false

    /// Draws the symbol and the words.
    ///
    /// - Parameter configuration: The symbol and the words.
    /// - Returns: Both of them.
    func makeBody(configuration: Configuration) -> some View {
        SymbolAndWords(label: configuration, isSymbolLast: isSymbolLast)
    }
}

/// A symbol and the words beside it.
private struct SymbolAndWords: View {
    /// The symbol and the words.
    let label: LabelStyleConfiguration

    /// Whether the symbol stands behind the words.
    let isSymbolLast: Bool

    /// Whether the words need the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// Where the lines of the words begin.
    @Environment(\.multilineTextAlignment) private var lineAlignment

    /// The room between the symbol and the words beside it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The room between the symbol and the words below it.
    @ScaledMetric(relativeTo: .body) private var smallGap = DbfTokens.Sizes.space1

    /// Both of them, of which VoiceOver reads only the words.
    var body: some View {
        arrangement {
            if !isSymbolLast { symbol }
            label.title
            if isSymbolLast { symbol }
        }
    }

    /// The symbol, which only decorates the words.
    private var symbol: some View {
        label.icon.accessibilityHidden(true)
    }

    /// Both side by side, or above each other where a line has little room.
    private var arrangement: AnyLayout {
        let edge = lineAlignment == .leading ? HorizontalAlignment.leading : .center
        return isRoomScarce
            ? AnyLayout(VStackLayout(alignment: edge, spacing: smallGap))
            : AnyLayout(HStackLayout(spacing: gap))
    }
}
