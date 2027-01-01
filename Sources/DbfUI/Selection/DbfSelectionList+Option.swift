import Foundation

/// What stands in the list.
extension DbfSelectionList {
    /// One of the options.
    public struct Option {
        /// What the app gets when somebody chooses this option.
        let value: Value

        /// The name of the option, in the language of the app.
        let name: String

        /// Further names, which only the search knows.
        let synonyms: [String]

        /// Creates an option.
        ///
        /// - Parameters:
        ///   - value: What the app gets when somebody chooses this option.
        ///   - label: The name of the option, by which a search finds it.
        ///   - synonyms: Further names, which only the search knows.
        public init(_ value: Value, _ label: LocalizedStringResource, synonyms: [String] = []) {
            self.value = value
            name = String(localized: label)
            self.synonyms = synonyms
        }
    }
}

/// Long lists stand best in a constant, which every part of an app may use.
extension DbfSelectionList.Option: Sendable where Value: Sendable {}
