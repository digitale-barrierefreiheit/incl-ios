/// The items of a carousel that people see at the moment.
struct ItemsInView: Equatable {
    /// The place of the first item in view, beginning with zero.
    let front: Int

    /// How many items people see side by side.
    let count: Int

    /// The number of all items.
    let total: Int

    /// Finds the items that fill the list.
    ///
    /// - Parameters:
    ///   - front: The place of the item that should be in front. At the end, the last items fill the list.
    ///   - count: How many items people see side by side.
    ///   - total: The number of all items.
    init(front: Int, count: Int, total: Int) {
        self.front = max(0, min(front, total - count))
        self.count = count
        self.total = total
    }

    /// Whether people see all items at once, so that there is nothing to move.
    var areAll: Bool { count >= total }

    /// The item in front once people see the last ones.
    var lastFront: Int { max(0, total - count) }

    /// Whether something stands before the items in view.
    var leadsBack: Bool { front > 0 }

    /// Whether something follows the items in view.
    var leadsOn: Bool { front < lastFront }

    /// Finds out whether people see an item.
    ///
    /// - Parameter item: The place of the item.
    /// - Returns: Whether it is in view.
    func contains(_ item: Int) -> Bool {
        (front..<front + count).contains(item)
    }

    /// Finds the item in front as soon as more or fewer items have room side by side.
    ///
    /// - Parameters:
    ///   - count: How many items have room then.
    ///   - item: The place of the item that should not vanish, such as the one with the focus, or nothing.
    /// - Returns: The place of the item in front. It stays the same as long as people see the other one, too.
    func front(among count: Int, keeping item: Int?) -> Int {
        guard let item, item < total, contains(item) else { return front }
        return max(front, item - count + 1)
    }

    /// Finds the item that comes into view as soon as another one is in front.
    ///
    /// - Parameter next: The place of the item that comes to the front.
    /// - Returns: Of several cards the last one, but the first one on the way back. At the end, it is always
    ///   the last one.
    func newItem(with next: Int) -> Int {
        let isOnwards = next > front || next == lastFront
        return isOnwards ? next + count - 1 : next
    }
}
