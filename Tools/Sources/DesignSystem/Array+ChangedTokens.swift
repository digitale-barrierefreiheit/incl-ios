/// Tokens of which another file changes only some.
extension Array where Element == DesignToken {
    /// Puts changed tokens in the place of those with the same names.
    ///
    /// - Parameter changes: The changed tokens.
    /// - Returns: All tokens in their order.
    func changed(by changes: [DesignToken]) -> [DesignToken] {
        let changesByPath = Dictionary(uniqueKeysWithValues: changes.map { ($0.path, $0) })
        return map { changesByPath[$0.path] ?? $0 }
    }
}
