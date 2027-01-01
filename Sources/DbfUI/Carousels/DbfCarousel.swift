import SwiftUI

/// Several pictures or cards that people look at one after the other in the same place.
///
/// ```swift
/// DbfCarousel(
///     "Fotos vom Sommerfest",
///     items: photos,
///     description: { photo in photo.description },
///     itemLabel: "Foto",
///     previousLabel: "Voriges Foto",
///     nextLabel: "Nächstes Foto"
/// ) { photo in
///     DbfCarouselItem {
///         Image(photo.name).resizable().scaledToFit().accessibilityLabel(photo.description)
///     }
/// }
/// ```
///
/// It never moves by itself, and nothing starts anew after the last item. When somebody turns the device, the
/// same item stays in view.
///
/// With pictures, it stands on the background of a page or on a calm ``DbfBand``, with cards only on the
/// background of a page.
public struct DbfCarousel<Item: Identifiable, Content: View>: View {
    /// What the carousel shows.
    private let label: LocalizedStringKey

    /// What people look at.
    private let items: [Item]

    /// Says what an item shows.
    private let description: (Item) -> String

    /// The names of the items and of both buttons.
    private let words: CarouselWords

    /// What the carousel shows, and how.
    private let plan: CarouselPlan

    /// Shows an item.
    private let content: (Item) -> Content

    /// The width of the place in which the carousel stands.
    @State private var width = DbfTokens.Sizes.containerNarrow

    /// The height of the window.
    @State private var windowHeight = CGFloat.infinity

    /// How large the person reads.
    @TextScale private var textScale: CGFloat

    /// Creates a carousel.
    ///
    /// - Parameters:
    ///   - label: What the carousel shows, such as „Fotos vom Sommerfest“. VoiceOver reads it. Mostly it also
    ///     stands above the carousel as a heading.
    ///   - items: Three to seven contents. Pictures may be up to 15 together with `showsWords`.
    ///   - description: What a picture shows, or the title of a card. VoiceOver reads it after a button has
    ///     brought the content into view.
    ///   - itemLabel: The word for a content, such as „Foto“.
    ///   - previousLabel: The name of the button that leads back, such as „Voriges Foto“.
    ///   - nextLabel: The name of the button that leads on, such as „Nächstes Foto“.
    ///   - showsWords: Whether both buttons stand below the pictures and show their names, with a number
    ///     beside them. The beginning of the next picture then shows at the edge.
    ///   - areArrowsBeside: Whether the arrows stand beside the pictures instead of on them, because there
    ///     are words at their edges.
    ///   - aspectRatio: The width of all pictures divided by their height, or `nil` for cards.
    ///   - content: Shows a content: a ``DbfCarouselItem`` or a ``DbfCard``.
    public init(
        _ label: LocalizedStringKey,
        items: [Item],
        description: @escaping (Item) -> String,
        itemLabel: LocalizedStringResource = "Bild",
        previousLabel: LocalizedStringKey = "Voriges Bild",
        nextLabel: LocalizedStringKey = "Nächstes Bild",
        showsWords: Bool = false,
        areArrowsBeside: Bool = false,
        aspectRatio: CGFloat? = 16 / 9,
        @ViewBuilder content: @escaping (Item) -> Content
    ) {
        self.label = label
        self.items = items
        self.description = description
        words = CarouselWords(item: itemLabel, previous: previousLabel, next: nextLabel)
        plan = CarouselPlan(
            itemCount: items.count,
            format: aspectRatio,
            showsWords: showsWords,
            areArrowsBeside: areArrowsBeside
        )
        self.content = content
    }

    /// The items with everything that leads through them.
    public var body: some View {
        Group(subviews: ForEach(items) { content($0) }) { views in
            CarouselParts(
                items: zip(items, views).map { CarouselItem(view: $1, description: description($0)) },
                plan: plan(for: views),
                room: room,
                words: words
            )
            .warnsDevelopers(about: misuses(of: views))
        }
        .environment(\.pictureFormat, plan.format)
        .environment(\.cardSetting, CardSetting(within: listWidth / textScale, isJoined: false))
        .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
        .onGeometryChange(for: CGFloat.self, of: \.size.width) { width = $0 }
        .background { WindowHeight { windowHeight = $0 }.accessibilityHidden(true) }
        .takingNeededHeight()
        .accessibilityElement(children: .contain)
        .accessibilityLabel(label)
    }

    /// The room of the carousel.
    private var room: CarouselRoom {
        CarouselRoom(width: width, windowHeight: windowHeight, textScale: textScale)
    }

    /// Leaves out what the app does not show yet, such as pictures that it is still loading.
    ///
    /// - Parameter views: What the app shows for its items.
    /// - Returns: What the app wants to show, as far as it exists. Nothing leads to the rest.
    private func plan(for views: SubviewsCollection) -> CarouselPlan {
        var existing = plan
        existing.itemCount = views.count
        return existing
    }

    /// The width of the list, which decides how much room the words of a card have.
    private var listWidth: CGFloat { plan.arrangement(in: room).listWidth }

    /// Finds out whether people can use what the app shows.
    ///
    /// - Parameter views: What the app shows for its items.
    /// - Returns: What is wrong.
    private func misuses(of views: SubviewsCollection) -> [Misuse] {
        CarouselCheck(
            itemCount: items.count,
            kinds: views.map(\.containerValues.cardKind),
            showsWords: plan.showsWords
        ).misuses
    }
}
