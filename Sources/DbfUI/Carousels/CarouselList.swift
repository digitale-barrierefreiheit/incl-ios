import SwiftUI

/// The list of a carousel, which holds all items side by side.
///
/// All of them are there from the start, so that the list is as high as the highest one, and nothing below it
/// ever moves.
struct CarouselList: View {
    /// The pictures or cards.
    let items: [CarouselItem]

    /// How the items share the width of the list.
    let arrangement: CarouselArrangement

    /// How far the list reaches out of its place.
    ///
    /// Otherwise it would cut off the shadows of cards.
    let roomForShadows: CGFloat

    /// The item in front, which also changes when people swipe.
    @Binding var front: ItemInFront<Subview.ID>

    /// The place of the item with the focus, or nothing if the focus is elsewhere.
    @State private var focusedItem: Int?

    /// The items, of which the list never stops between two.
    var body: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .top, spacing: arrangement.gap) {
                ForEach(items) { $0.view.frame(width: arrangement.itemWidth, alignment: .leading) }
            }
            .scrollTargetLayout()
            .modifier(FocusedItem(step: arrangement.itemWidth + arrangement.gap, item: $focusedItem))
            .padding(.vertical, roomForShadows)
        }
        .scrollTargetBehavior(.viewAligned)
        .scrollPosition(id: $front.position, anchor: .leading)
        .onChange(of: items.map(\.id)) { front.staysInPlace(when: $0, become: $1) }
        .onChange(of: arrangement) { adapt(from: $0.itemsInView, to: $1.itemsInView) }
        .onChange(of: front.isAdapting, initial: true) { front.isAdapting = false }
        .scrollIndicators(.hidden)
        .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
        .contentMargins(.leading, roomForShadows, for: .scrollContent)
        .contentMargins(.trailing, roomForShadows + arrangement.roomBehindItems, for: .scrollContent)
        .frame(width: arrangement.listWidth + 2 * roomForShadows)
        .padding(-roomForShadows)
        .takingNeededHeight()
    }

    /// Stays with the item in front, although all of them get another width, such as when somebody turns the
    /// device.
    ///
    /// If fewer have room then, the item with the focus does not vanish.
    ///
    /// - Parameters:
    ///   - before: How many items people have seen side by side until now.
    ///   - now: How many they see from now on.
    private func adapt(from before: Int, to now: Int) {
        front.isAdapting = true
        let former = items.firstIndex { $0.id == front.id } ?? 0
        let inView = ItemsInView(front: former, count: before, total: items.count)
        let next = inView.front(among: now, keeping: focusedItem)
        if next > inView.front { front.id = items[next].id }
    }
}
