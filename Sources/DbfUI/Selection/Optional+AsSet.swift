/// Answers to a question with only one possible answer.
extension Optional where Wrapped: Hashable {
    /// The answer as a set, which is empty as long as there is none.
    ///
    /// A list so works in the same way for one answer and for several.
    var asSet: Set<Wrapped> {
        get { Set([self].compactMap(\.self)) }
        set { self = newValue.first }
    }
}
