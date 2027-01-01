/// Says in words which items of a carousel people see.
struct ItemNumbers {
    /// The word for an item, such as „Bild“.
    let itemLabel: String

    /// The number of all items.
    let total: Int

    /// Says which items are in view.
    ///
    /// - Parameter inView: The items in view.
    /// - Returns: The number of the item, such as „Bild 2 von 5“, or „2 bis 4 von 5“ for several cards.
    func number(of inView: ItemsInView) -> String {
        guard inView.count > 1 else { return number(of: inView.front) }
        return Words.numbers(from: inView.front + 1, through: inView.front + inView.count, of: total)
    }

    /// Says which items are in view at the end, which takes more room than every other number.
    ///
    /// - Parameter count: How many items people see side by side.
    /// - Returns: The number of the last items.
    func longest(for count: Int) -> String {
        number(of: ItemsInView(front: total, count: count, total: total))
    }

    /// Says what has come into view.
    ///
    /// - Parameters:
    ///   - item: The place of the item.
    ///   - description: What the item shows.
    /// - Returns: The number of the item and what it shows.
    func introduction(of item: Int, showing description: String) -> String {
        Words.introduction(number(of: item), to: description)
    }

    /// Says the number of a single item.
    ///
    /// - Parameter item: The place of the item.
    /// - Returns: Its number, such as „Bild 2 von 5“.
    private func number(of item: Int) -> String {
        Words.number(item + 1, of: total, named: itemLabel)
    }
}
