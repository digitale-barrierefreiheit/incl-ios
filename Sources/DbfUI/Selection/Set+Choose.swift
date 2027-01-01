/// Sets of what people have chosen from a list.
extension Set {
    /// Chooses an element.
    ///
    /// - Parameters:
    ///   - element: The element. Where several can be chosen, a second time takes it back.
    ///   - isSingle: Whether it takes the place of the former one, because only one can be chosen.
    mutating func choose(_ element: Element, isSingle: Bool) {
        if isSingle {
            self = [element]
        } else {
            self[contains: element].toggle()
        }
    }
}
