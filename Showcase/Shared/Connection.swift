import Foundation

/// The connection over which the showcase seems to send something.
enum Connection {
    /// The setting of the app that says how many seconds an answer takes.
    private static let delayKey = "SecondsToAnswer"

    /// The settings of an app that people wait for longer, so that a test can do something meanwhile.
    ///
    /// - Parameter seconds: How many seconds an answer takes.
    /// - Returns: What the test hands over to the app.
    static func slow(seconds: Int) -> [String] {
        ["-\(delayKey)", "\(seconds)"]
    }

    /// Waits for an answer.
    ///
    /// - Parameter shortestDelay: How many seconds the answer takes at least.
    /// - Returns: Whether the answer has come. It never does if the app needs it no longer.
    static func hasAnswered(after shortestDelay: TimeInterval = 1) async -> Bool {
        let delay = UserDefaults.standard.double(forKey: delayKey)
        return (try? await Task.sleep(for: .seconds(max(delay, shortestDelay)))) != nil
    }
}
