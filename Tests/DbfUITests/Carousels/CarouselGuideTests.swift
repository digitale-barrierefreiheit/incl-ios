import SwiftUI
import Testing

@testable import DbfUI

/// A press leads exactly one item on, and VoiceOver says where it has led.
struct CarouselGuideTests {
    /// Stands before some items.
    ///
    /// - Parameters:
    ///   - front: The place of the first item in view.
    ///   - count: How many items people see side by side.
    /// - Returns: What leads through five pictures from there.
    private func guide(at front: Int, seeing count: Int = 1) -> CarouselGuide {
        CarouselGuide(
            inView: ItemsInView(front: front, count: count, total: 5),
            numbers: ItemNumbers(itemLabel: "Bild", total: 5),
            shows: { ["Fest", "Tisch", "Kalender", "Gesetz", "Norm"][$0] }
        )
    }

    /// The list glides to a neighbor, so that people see where it comes from.
    @Test func glidesToANeighbor() {
        let step = guide(at: 1).step(to: 2)
        #expect(step == CarouselStep(front: 2, glides: true, news: "Bild 3 von 5: Kalender"))
    }

    /// On a longer way the list jumps, because bright and dark pictures could flash by.
    @Test func jumpsOverSeveralItems() {
        let step = guide(at: 0).step(to: 4)
        #expect(step == CarouselStep(front: 4, glides: false, news: "Bild 5 von 5: Norm"))
    }

    /// Where nothing follows, people only hear once more where they are.
    ///
    /// - Parameters:
    ///   - front: The place of the item in view.
    ///   - next: A place where there is no item.
    ///   - number: What VoiceOver says.
    @Test(arguments: [(0, -1, "Bild 1 von 5"), (4, 5, "Bild 5 von 5")])
    func staysAtTheEnds(front: Int, next: Int, number: String) {
        #expect(guide(at: front).step(to: next) == CarouselStep(front: front, glides: false, news: number))
    }

    /// Of several cards, VoiceOver names the one that has come into view.
    @Test func namesTheNewCard() {
        #expect(guide(at: 0, seeing: 2).step(to: 1).news == "Bild 3 von 5: Kalender")
        #expect(guide(at: 2, seeing: 2).step(to: 1).news == "Bild 2 von 5: Tisch")
    }

    /// The keys of a keyboard lead to the neighbors and to both ends.
    ///
    /// - Parameters:
    ///   - key: The key.
    ///   - next: The item to which it leads.
    @Test(arguments: [(KeyEquivalent.leftArrow, 1), (.rightArrow, 3), (.home, 0), (.end, 4)])
    func followsKeys(key: KeyEquivalent, next: Int) {
        #expect(guide(at: 2).item(for: key, in: .leftToRight) == next)
    }

    /// In Arabic or Hebrew, the next item stands on the left.
    @Test func followsTheReadingDirection() {
        #expect(guide(at: 2).item(for: .leftArrow, in: .rightToLeft) == 3)
        #expect(guide(at: 2).item(for: .rightArrow, in: .rightToLeft) == 1)
    }

    /// Every other key keeps its meaning.
    @Test func leavesOtherKeysAlone() {
        #expect(guide(at: 2).item(for: .space, in: .leftToRight) == nil)
    }
}
