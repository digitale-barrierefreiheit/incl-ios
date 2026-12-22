/// Choices among values that may change while the app runs, such as the areas of an app.
extension Hashable {
    /// This value, or the first of others if it is none of them.
    ///
    /// Setting it chooses another value.
    ///
    /// - Parameter values: The values from which people choose.
    subscript(orFirstOf values: [Self]) -> Self {
        get { values.contains(self) ? self : values.first ?? self }
        set { self = newValue }
    }
}
