import Testing

@testable import DbfUI

/// People go through a carousel item by item, and nothing starts anew after the last one.
struct ItemsInViewTests {
    /// At the beginning and at the end, only one way is open.
    ///
    /// - Parameters:
    ///   - front: The place of the first item in view.
    ///   - leadsBack: Whether something stands before it.
    ///   - leadsOn: Whether something follows the items in view.
    @Test(arguments: [(0, false, true), (1, true, true), (2, true, false)])
    func endsAtBothSides(front: Int, leadsBack: Bool, leadsOn: Bool) {
        let cards = ItemsInView(front: front, count: 3, total: 5)
        #expect(cards.leadsBack == leadsBack)
        #expect(cards.leadsOn == leadsOn)
    }

    /// The last items fill the list, whichever one should stand in front.
    @Test func fillsTheListAtTheEnd() {
        #expect(ItemsInView(front: 4, count: 3, total: 5).front == 2)
        #expect(ItemsInView(front: 4, count: 1, total: 5).front == 4)
        #expect(ItemsInView(front: 7, count: 1, total: 5).front == 4)
    }

    /// The dots of all items in view are filled.
    @Test func containsWhatPeopleSee() {
        let cards = ItemsInView(front: 1, count: 2, total: 5)
        #expect((0..<5).filter(cards.contains) == [1, 2])
    }

    /// Where all items have room side by side, nothing leads on.
    @Test func knowsWhetherPeopleSeeAll() {
        let cards = ItemsInView(front: 0, count: 3, total: 3)
        #expect(cards.areAll)
        #expect(!cards.leadsBack && !cards.leadsOn)
        #expect(!ItemsInView(front: 0, count: 2, total: 3).areAll)
        #expect(ItemsInView(front: 0, count: 1, total: 0).areAll)
    }

    /// Of several cards, the last one is new on the way on, and the first one on the way back.
    ///
    /// At the end, it is always the last one, because people have come there to see it.
    ///
    /// - Parameters:
    ///   - front: The place of the first item in view.
    ///   - next: The item that comes to the front.
    ///   - newItem: The item that comes into view.
    @Test(arguments: [(0, 1, 3), (1, 0, 0), (1, 2, 4), (2, 1, 1), (2, 2, 4)])
    func knowsWhatIsNew(front: Int, next: Int, newItem: Int) {
        #expect(ItemsInView(front: front, count: 3, total: 5).newItem(with: next) == newItem)
    }

    /// A card with the focus stays in view where fewer cards have room, such as on a phone that people turn.
    ///
    /// The first card stays in front if nothing would vanish by that, or if nobody has seen the other one.
    ///
    /// - Parameters:
    ///   - item: The place of the card with the focus, or nothing if the focus is elsewhere.
    ///   - count: How many cards people see side by side from now on.
    ///   - front: The place of the card in front after that.
    @Test(arguments: [(3, 1, 3), (3, 2, 2), (2, 2, 1), (3, 3, 1), (4, 1, 1), (0, 1, 1), (nil, 1, 1)])
    func keepsTheFocusInView(item: Int?, count: Int, front: Int) {
        let cards = ItemsInView(front: 1, count: 3, total: 5)
        #expect(cards.front(among: count, keeping: item) == front)
    }

    /// An app may take the card with the focus away in the same moment.
    @Test func forgetsACardThatHasGone() {
        #expect(ItemsInView(front: 0, count: 3, total: 2).front(among: 1, keeping: 2) == 0)
    }
}
