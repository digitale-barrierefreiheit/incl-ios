import SwiftUI

/// Makes the title of a disclosure a row that opens and closes its content.
struct DisclosureTitleStyle: ButtonStyle {
    /// Whether the content is open.
    let isExpanded: Bool

    /// Draws the row.
    ///
    /// - Parameter configuration: The title, and whether somebody presses it.
    /// - Returns: The row.
    func makeBody(configuration: Configuration) -> some View {
        DisclosureRow(configuration: configuration, isExpanded: isExpanded)
    }
}

/// The title of a disclosure and the symbol that shows whether its content is open.
private struct DisclosureRow: View {
    /// The title, and whether somebody presses it.
    let configuration: ButtonStyleConfiguration

    /// Whether the content is open.
    let isExpanded: Bool

    /// Where the disclosure stands.
    @Environment(\.disclosurePlace) private var place

    /// Whether the title needs the room of the symbol.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// Whether a pointer rests on the row.
    @State private var isUnderPointer = false

    /// The room between the title and the symbol, and above and below both.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The title at the start of the row and the symbol at its end.
    ///
    /// The tint of a touched row reaches a little further than the words, which stay in line with the texts
    /// around them.
    var body: some View {
        arrangement {
            configuration.label.withoutLinks(in: palette.title)
            DisclosureSign(isExpanded: isExpanded).foregroundStyle(palette.sign)
        }
        .dbfTextStyle(.label)
        .padding(.vertical, gap)
        .frame(minHeight: place.rowHeight)
        .background { Rectangle().fill(palette.fill).padding(.horizontal, -DbfTokens.Sizes.space2) }
        .contentShape(Rectangle())
        .onHover { isUnderPointer = $0 }
    }

    /// The symbol behind the title, or below it where a line has little room.
    private var arrangement: AnyLayout {
        .symbolAtEnd(isRoomScarce: isRoomScarce, gap: gap)
    }

    /// The colors of the row in this moment.
    private var palette: DisclosurePalette {
        place.palette(isTouched: isUnderPointer || configuration.isPressed)
    }
}

/// The symbol of the system for something that opens in its place.
private struct DisclosureSign: View {
    /// Whether the content is open.
    let isExpanded: Bool

    /// An arrow that points to the end of the line, or down to the open content.
    ///
    /// Both take the same room, so that the title never moves.
    var body: some View {
        Image(systemName: "chevron.down")
            .hidden()
            .overlay { Image(systemName: isExpanded ? "chevron.down" : "chevron.forward") }
            .accessibilityHidden(true)
    }
}
