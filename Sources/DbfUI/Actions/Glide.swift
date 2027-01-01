/// A page that glides to another place without a finger on it.
///
/// People move it like this, and so does the system when the keyboard has opened: it looks for the line in
/// which they write.
struct Glide {
    /// The time that the system takes for it.
    private static let search = Duration.seconds(1)

    /// When the page glides.
    let moment: ContinuousClock.Instant

    /// Tells whether people move the page.
    ///
    /// - Parameter opening: When the keyboard has opened last, or nothing if it has not yet.
    /// - Returns: Whether the system is done with its search by then.
    func isMadeByPeople(after opening: ContinuousClock.Instant?) -> Bool {
        opening.map { moment - $0 >= Self.search } ?? true
    }
}
