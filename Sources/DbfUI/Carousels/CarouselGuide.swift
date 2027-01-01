import SwiftUI

/// Leads people through a carousel, one item after the other.
struct CarouselGuide {
    /// The items that people see now.
    let inView: ItemsInView

    /// The words for their numbers.
    let numbers: ItemNumbers

    /// Says what an item shows.
    let shows: (_ item: Int) -> String

    /// Finds out where a step leads.
    ///
    /// The list only glides to a neighbor. On a longer way, bright and dark pictures could flash by.
    ///
    /// - Parameter next: The place of the item that should come to the front.
    /// - Returns: The step. Where there is no such item, it only says once more where people are.
    func step(to next: Int) -> CarouselStep {
        guard (0...inView.lastFront).contains(next) else {
            return CarouselStep(front: inView.front, glides: false, news: numbers.number(of: inView))
        }
        let newItem = inView.newItem(with: next)
        return CarouselStep(
            front: next,
            glides: abs(next - inView.front) < 2,
            news: numbers.introduction(of: newItem, showing: shows(newItem))
        )
    }

    /// Finds the item to which a key of a keyboard leads.
    ///
    /// - Parameters:
    ///   - key: The key.
    ///   - direction: The reading direction, in which the next item stands.
    /// - Returns: The place of the item, or nothing if the key has another meaning.
    func item(for key: KeyEquivalent, in direction: LayoutDirection) -> Int? {
        let onTheRight = direction == .leftToRight ? 1 : -1
        return switch key {
        case .leftArrow: inView.front - onTheRight
        case .rightArrow: inView.front + onTheRight
        case .home: 0
        case .end: inView.lastFront
        default: nil
        }
    }
}
