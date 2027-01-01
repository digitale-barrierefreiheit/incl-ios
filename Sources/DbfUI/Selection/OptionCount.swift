import Foundation

/// Says how many options a list has, and how many of them people have chosen or found.
struct OptionCount {
    /// Names a number of options, such as „29 Sprachen“.
    let name: (Int) -> LocalizedStringResource

    /// Counts all options.
    ///
    /// - Parameters:
    ///   - all: How many options there are.
    ///   - chosen: How many of them people have chosen, or nothing if they can choose only one.
    /// - Returns: What stands above the options.
    func words(of all: Int, chosen: Int?) -> String {
        let options = String(localized: name(all))
        guard let chosen else { return options }
        return chosen == 0 ? Words.noneChosen(of: options) : Words.chosen(chosen, of: options)
    }

    /// Counts the options that fit a search.
    ///
    /// - Parameter found: How many they are.
    /// - Returns: What stands above the options meanwhile.
    func words(found: Int) -> String {
        found == 0 ? Words.nothingFound : Words.found(String(localized: name(found)))
    }
}
