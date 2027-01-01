import SwiftUI

/// A word on a small label behind a name, for an entry that is different from the others at the moment.
///
/// Name and badge stand side by side as long as both have room, and VoiceOver reads them together:
///
/// ```swift
/// let name = Text("Reparatur-Café")
/// let badge = DbfBadge("Abgesagt", type: .emphasis)
///
/// ViewThatFits(in: .horizontal) {
///     HStack(alignment: .firstTextBaseline, spacing: 8) {
///         name
///         badge
///     }
///     VStack(alignment: .leading, spacing: 4) {
///         name
///         badge
///     }
/// }
/// .accessibilityElement(children: .combine)
/// ```
public struct DbfBadge: View {
    /// The word.
    private let text: LocalizedStringKey

    /// How the badge looks.
    private let look: BadgeLook

    /// The surface on which the badge stands.
    @Environment(\.dbfSurface) private var surface

    /// How people look at the colors.
    @Environment(\.appearance) private var appearance

    /// Whether the word needs the room of the margins.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// Creates a badge.
    ///
    /// - Parameters:
    ///   - text: One word that describes the entry, such as „Ausgebucht“, or two at most.
    ///   - type: How much the badge stands out.
    ///   - isSquare: Whether the label has corners instead of round ends, so that nobody takes it for a
    ///     toggle button. An app shows all of its badges in the same form.
    public init(_ text: LocalizedStringKey, type: DbfBadgeType = .quiet, isSquare: Bool = false) {
        self.text = text
        look = BadgeLook(type: type, isSquare: isSquare)
    }

    /// The word on its label.
    public var body: some View {
        BadgeLabel(
            words: Text(text),
            palette: look.palette(hasMoreContrast: appearance.hasMoreContrast),
            margins: look.margins(isRoomScarce: isRoomScarce),
            roundEnds: look.roundEnds,
            hasBar: look.hasBar,
            isBold: look.isBold
        )
        .takingColors(of: look.surface(on: surface))
    }
}
