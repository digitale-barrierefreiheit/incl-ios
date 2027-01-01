/// Something has begun or ended, which people have to learn.
struct ProgressChange: Equatable {
    /// Whether something goes on now.
    let isRunning: Bool

    /// Whether VoiceOver has read a part that is gone, and has not gone on since.
    let hasLostItsPlace: Bool

    /// Notes a change.
    ///
    /// - Parameters:
    ///   - isRunning: Whether something goes on now.
    ///   - isPartRead: Whether VoiceOver reads a part that vanishes now.
    ///   - last: The change before, if VoiceOver has not yet dealt with it, such as when something small ends
    ///     at once.
    init(isRunning: Bool, isPartRead: Bool, after last: ProgressChange? = nil) {
        self.isRunning = isRunning
        hasLostItsPlace = isPartRead || last?.hasLostItsPlace == true
    }

    /// Whether VoiceOver has to say what has changed.
    ///
    /// If it goes on to the bar, it reads the same words there.
    var isWorthSaying: Bool { !(isRunning && hasLostItsPlace) }
}
