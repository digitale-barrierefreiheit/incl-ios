import CoreGraphics

/// The way of the focus of a keyboard or of an assistive app, such as VoiceOver, since people have used a
/// control.
///
/// If the page changes around the control, the system itself moves the focus: into a question that opens,
/// back to the page, or away from a control that vanishes. Nobody has gone on to something else then.
struct FocusWalk {
    /// The time that the system takes for it, sometimes with more than one step.
    private static let search = Duration.seconds(1)

    /// Whether people could reach the control at the last step.
    private var reach = ControlReach.open

    /// The first step after the page has changed, or nothing as long as it is as it was.
    private var change: ContinuousClock.Instant?

    /// Follows a step.
    ///
    /// - Parameters:
    ///   - control: Where the control stands on the screen, or nowhere if it has left the page.
    ///   - reach: Whether people can reach the control now.
    ///   - step: The step.
    /// - Returns: Whether people have gone on to something else with it.
    mutating func leaves(_ control: CGRect, reach: ControlReach, with step: FocusStep) -> Bool {
        if reach != self.reach {
            self.reach = reach
            change = step.moment
        }
        let isMadeBySystem = change.map { step.moment - $0 < Self.search } ?? false
        return reach != .covered && !isMadeBySystem && step.leaves(control)
    }
}
