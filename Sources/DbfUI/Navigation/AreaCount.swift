/// How much waits in an area of an app, as its navigation shows it.
struct AreaCount {
    /// The highest number that has room in the navigation.
    private static let highestNumber = 99

    /// How much waits.
    let number: Int

    /// What stands at the symbol or behind the name, or nothing if nothing waits.
    var words: String? {
        guard number > 0 else { return nil }
        return number > Self.highestNumber ? "\(Self.highestNumber)+" : "\(number)"
    }
}
