/// The name of a constant or a case in Swift, made of the names that the design system uses.
struct SwiftName: CustomStringConvertible {
    /// The name in camel case, such as `borderControl`.
    let description: String

    /// Joins names of the design system.
    ///
    /// - Parameter names: Names whose words are joined by hyphens, such as `gutter-narrow`.
    init(_ names: [String]) {
        let words = names.flatMap { $0.split(separator: "-") }
        let capitalized = words.dropFirst().map { $0.prefix(1).uppercased() + $0.dropFirst() }
        description = (words.first.map(String.init) ?? "") + capitalized.joined()
    }
}
