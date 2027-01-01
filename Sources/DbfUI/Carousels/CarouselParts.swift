import SwiftUI

/// The list of a carousel, and everything that leads people through it.
struct CarouselParts: View {
    /// The pictures or cards.
    let items: [CarouselItem]

    /// What the app wants to show.
    let plan: CarouselPlan

    /// The room of the carousel.
    let room: CarouselRoom

    /// The names of the items and of both buttons.
    let words: CarouselWords

    /// The item in front.
    @State private var front = ItemInFront<Subview.ID>()

    /// What VoiceOver says about the last step, as long as nobody has heard it.
    @State private var news: String?

    /// Whether people want as little motion as possible.
    @Environment(\.accessibilityReduceMotion) private var isMotionReduced

    /// The direction in which the next item stands.
    @Environment(\.layoutDirection) private var layoutDirection

    /// The list with its arrows and dots, or with both buttons in words.
    ///
    /// Where people see all items, nothing leads on. If this changes, such as when somebody turns the device,
    /// the list stays the same one, and an item keeps the focus.
    var body: some View {
        let layout = plan.layout(in: room)
        layout {
            list
            if arrangement.arrows != nil {
                ArrowButton(way: back, side: arrangement.arrowSide)
                ArrowButton(way: forward, side: arrangement.arrowSide)
                dots
            } else if !inView.areAll {
                buttonsAndNumber
            }
        }
        .announcesOnce($news)
    }

    /// The items, through which people also swipe.
    private var list: some View {
        CarouselList(
            items: items,
            arrangement: arrangement,
            roomForShadows: plan.format == nil ? DbfTokens.Sizes.shadowOffsetHover : 0,
            front: $front
        )
    }

    /// The dots, from which the keys of a keyboard lead on.
    private var dots: some View {
        CarouselDots(inView: inView, number: number, side: room.dotSide).hearsCarouselKeys(follow)
    }

    /// Both buttons with their names, and the number beside them.
    private var buttonsAndNumber: some View {
        ButtonsAndNumber(
            back: back,
            forward: forward,
            number: number,
            longestNumber: numbers.longest(for: inView.count),
            follow: follow
        )
    }

    /// How the parts share the room.
    private var arrangement: CarouselArrangement { plan.arrangement(in: room) }

    /// The items that people see.
    private var inView: ItemsInView {
        ItemsInView(
            front: items.firstIndex { $0.id == front.id } ?? 0,
            count: arrangement.itemsInView,
            total: items.count
        )
    }

    /// The words for the numbers of the items.
    private var numbers: ItemNumbers {
        ItemNumbers(itemLabel: String(localized: words.item), total: items.count)
    }

    /// The number of the items that people see.
    private var number: String { numbers.number(of: inView) }

    /// The way back.
    private var back: CarouselWay {
        CarouselWay(label: words.previous, direction: .backward, isOpen: inView.leadsBack, number: number) {
            lead(to: inView.front - 1)
        }
    }

    /// The way on.
    private var forward: CarouselWay {
        CarouselWay(label: words.next, direction: .forward, isOpen: inView.leadsOn, number: number) {
            lead(to: inView.front + 1)
        }
    }

    /// What leads people from one item to the next.
    private var guide: CarouselGuide {
        CarouselGuide(inView: inView, numbers: numbers) { items[$0].spokenDescription }
    }

    /// Leads people to an item.
    ///
    /// Whoever goes through a carousel looks at it, so the page no longer moves to the answer to an earlier
    /// action.
    ///
    /// - Parameter next: The place of the item that should come to the front.
    private func lead(to next: Int) {
        LastAction.shared.forget()
        let step = guide.step(to: next)
        news = step.news
        withAnimation(step.glides && !isMotionReduced ? .default : nil) { front.id = items[step.front].id }
    }

    /// Follows a key of a keyboard.
    ///
    /// A key that somebody holds counts once, or bright and dark pictures could flash by.
    ///
    /// - Parameter press: The key.
    /// - Returns: Whether the key leads anywhere. Every other one keeps its meaning.
    private func follow(_ press: KeyPress) -> KeyPress.Result {
        guard press.modifiers.isDisjoint(with: [.command, .control, .option]),
            let next = guide.item(for: press.key, in: layoutDirection)
        else { return .ignored }
        if press.phase == .down { lead(to: next) }
        return .handled
    }
}
