/// Sets whose elements people turn on and off.
extension Set {
    /// Whether an element is in the set.
    ///
    /// Setting it puts the element in or takes it out.
    ///
    /// - Parameter element: The element.
    subscript(contains element: Element) -> Bool {
        get { contains(element) }
        set {
            if newValue {
                insert(element)
            } else {
                remove(element)
            }
        }
    }
}
