/// The item that stands in front in the list of a carousel.
struct ItemInFront<ID: Hashable>: Equatable {
    /// The item, or nothing as long as nobody has moved the list.
    var id: ID?

    /// Whether the list has to look for the item once more.
    ///
    /// The items are just getting another width, such as when somebody turns the device, or other neighbors.
    var isAdapting = false

    /// The item as SwiftUI learns it, which scrolls to every new one, and tells where a finger has moved the
    /// list.
    ///
    /// When the items get another width or other neighbors, SwiftUI keeps only how far the list has moved,
    /// stops there at some other item and may forget this one. It finds its way back if the item is gone for
    /// a moment.
    var position: ID? {
        get { isAdapting ? nil : id }
        set { id = newValue ?? id }
    }

    /// Stays with the item if an app changes the others, or with its place in the row if the item itself is
    /// gone, such as when the app loads all of them anew.
    ///
    /// Otherwise the number and the dots would name another item than the one that people see.
    ///
    /// - Parameters:
    ///   - before: The items until now.
    ///   - now: The items from now on. If they are fewer, the last one comes to the front.
    mutating func staysInPlace(when before: [ID], become now: [ID]) {
        isAdapting = true
        guard let id, !now.contains(id) else { return }
        self.id = now.prefix((before.firstIndex(of: id) ?? 0) + 1).last
    }
}
