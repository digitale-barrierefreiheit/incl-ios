import SwiftUI

/// A list of two to six cards of the same kind on the background of a page.
///
/// ```swift
/// DbfCardList {
///     DbfCard("Anbietervergleich", destination: providers) {
///         Text("Wir haben nachgefragt und zeigen, was die Anbieter versprechen.")
///     }
///     DbfCard("Overlay-Tools sind keine Lösung", destination: overlayTools) {
///         Text("Overlay-Tools wirken auf den ersten Blick praktisch.")
///     }
/// }
/// ```
///
/// Where there is room, cards stand side by side. How many depends on the width of the list and on the text
/// size. The cards of a row are equally wide and high, and none stands alone in a row.
public struct DbfCardList<Content: View>: View {
    /// Whether emphasis cards form one surface.
    private let isJoined: Bool

    /// The cards.
    private let content: Content

    /// The width of the list.
    @State private var width = DbfTokens.Sizes.containerNarrow

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// The room between two cards that stand apart.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space6

    /// Creates a list.
    ///
    /// - Parameters:
    ///   - isJoined: Whether emphasis cards form one surface, because they are the parts of a whole.
    ///   - content: The cards, each one a ``DbfCard``.
    public init(isJoined: Bool = false, @ViewBuilder content: () -> Content) {
        self.isJoined = isJoined
        self.content = content()
    }

    /// The cards in rows.
    public var body: some View {
        Group(subviews: content) { cards in
            Grid(horizontalSpacing: distance, verticalSpacing: distance) {
                ForEach(rows(of: cards.count), id: \.lowerBound) { row in
                    GridRow { cards[row] }
                }
            }
            .warnsDevelopers(
                about: CardCheck(kinds: cards.map(\.containerValues.cardKind), isJoined: isJoined).misuses
            )
        }
        .environment(\.cardSetting, CardSetting(within: relativeWidth, isJoined: isJoined))
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity)
        .onGeometryChange(for: CGFloat.self) {
            $0.size.width
        } action: {
            width = $0
        }
    }

    /// The width of the list, as it would be at the default text size.
    private var relativeWidth: CGFloat {
        width / textScale
    }

    /// The room between two cards.
    ///
    /// Joined cards have only thin seams.
    private var distance: CGFloat {
        isJoined ? DbfTokens.Sizes.space1 : gap
    }

    /// Divides the cards into rows.
    ///
    /// - Parameter count: How many cards the list has.
    /// - Returns: The places of the cards in each row.
    private func rows(of count: Int) -> [Range<Int>] {
        CardArrangement(of: count, within: relativeWidth).rows(of: count)
    }
}
