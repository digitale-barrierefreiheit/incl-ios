/// The last press of a button in an app, by which the next one is measured.
@MainActor
final class LastPress {
    /// The one that all buttons share.
    static let shared = LastPress()

    /// The press.
    private var press: Press?

    /// Takes the next press if it counts.
    ///
    /// - Parameter next: The next press.
    /// - Returns: Whether it counts. The second tap of a double tap does not if it has hit another button.
    func isFollowed(by next: Press) -> Bool {
        if let press, next.isAccident(after: press) { return false }
        press = next
        return true
    }

    /// Overlooks from now on how far the page is scrolled, because the library moves it to an answer.
    ///
    /// The second tap of a double tap still counts for nothing then, wherever the page goes.
    func expectAnswer() {
        press?.pages = []
    }
}
