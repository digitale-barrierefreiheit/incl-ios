import Testing

@testable import DbfUI

/// A carousel keeps the item in front, whatever happens to its list.
struct ItemInFrontTests {
    /// While the items get another width, the list looks for the item once more.
    @Test func letsTheListLookAgain() {
        var front = ItemInFront(id: 3)
        front.isAdapting = true
        #expect(front.position == nil)
        front.isAdapting = false
        #expect(front.position == 3)
    }

    /// The list may forget its item when somebody turns the device, but the carousel does not.
    @Test func keepsWhatTheListForgets() {
        var front = ItemInFront(id: 3)
        front.position = nil
        #expect(front.id == 3)
    }

    /// If an app takes the item away, the one that follows in its place comes to the front, or the last one.
    ///
    /// - Parameters:
    ///   - items: The items that are left.
    ///   - front: The one in front.
    @Test(arguments: [([1, 2, 4, 5], 4), ([1, 2], 2), ([6, 7, 8, 9], 8), ([5, 4, 3, 2, 1], 3)])
    func keepsThePlaceInTheRow(items: [Int], front: Int) {
        var itemInFront = ItemInFront(id: 3)
        itemInFront.staysInPlace(when: [1, 2, 3, 4, 5], become: items)
        #expect(itemInFront.id == front)
    }

    /// The list looks for its item once more if an app adds others before it or takes them away.
    ///
    /// - Parameter items: The items after the change.
    @Test(arguments: [[2, 3, 4, 5], [0, 1, 2, 3, 4, 5]])
    func looksAgainAfterAChange(items: [Int]) {
        var front = ItemInFront(id: 3)
        front.staysInPlace(when: [1, 2, 3, 4, 5], become: items)
        #expect(front.id == 3)
        #expect(front.isAdapting)
    }

    /// As long as nobody has moved the list, it begins with its first item, whatever that is.
    @Test func staysAtTheBeginning() {
        var front = ItemInFront<Int>()
        front.staysInPlace(when: [1, 2, 3], become: [2, 3])
        #expect(front.id == nil)
        front.id = 3
        front.staysInPlace(when: [2, 3], become: [])
        #expect(front.id == nil)
    }

    /// People move the list with a finger, too.
    @Test func followsTheList() {
        var front = ItemInFront(id: 3)
        front.position = 4
        #expect(front.id == 4)
    }
}
