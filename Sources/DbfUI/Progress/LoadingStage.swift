/// What people see of something that loads, in the course of time.
enum LoadingStage: CaseIterable {
    /// Nothing, because a sign for a short moment would only flash.
    case unnoticed

    /// A ring that turns, and a sentence that says what loads.
    case usual

    /// A ring that stands still, and a second sentence, so that nobody thinks that the app hangs.
    case slow

    /// How long the stage lasts, or nothing if it lasts until the end.
    var duration: Duration? {
        switch self {
        case .unnoticed: .seconds(1)
        case .usual: .seconds(LoadingRing.secondsInMotion)
        case .slow: nil
        }
    }

    /// Finds the words of the sign.
    ///
    /// - Parameters:
    ///   - label: What loads, as a sentence.
    ///   - slowLabel: What the sign says besides if it takes longer.
    /// - Returns: What people read, or nothing if there is no sign yet.
    func sentence(about label: String, whenSlow slowLabel: String) -> String? {
        switch self {
        case .unnoticed: nil
        case .usual: label
        case .slow: "\(label) \(slowLabel)"
        }
    }
}
