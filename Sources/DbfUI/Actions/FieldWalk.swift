import UIKit

/// The way of people through the fields of an app.
///
/// If a question or a sheet opens, the system closes the field in which people have written. Behind it, the
/// system leads them back. An app may also keep a field open that the return key has closed, such as for the
/// next entry of a list. Nobody has gone on to something else then.
@MainActor
struct FieldWalk {
    /// The time in which an app opens a field again that it keeps open.
    private static let reopening = Duration.seconds(1)

    /// The field that the system has closed, as long as nobody is back in it.
    private weak var interruptedField: UIView?

    /// The field that has closed last.
    private weak var closedField: UIView?

    /// When that field has closed.
    private var closing: ContinuousClock.Instant?

    /// Follows a step.
    ///
    /// - Parameters:
    ///   - step: What happens in a field.
    ///   - field: The field.
    ///   - isCovered: Whether something stands above the page of the field, such as a question.
    ///   - moment: When it happens.
    /// - Returns: Whether people have gone on to something else with it.
    mutating func goesOn(
        with step: FieldStep,
        in field: UIView,
        isCovered: Bool,
        at moment: ContinuousClock.Instant
    ) -> Bool {
        switch step {
        case .begin:
            defer { if field === interruptedField { interruptedField = nil } }
            return field !== interruptedField && !isKeptOpen(field, at: moment)
        case .change:
            return true
        case .end:
            if isCovered { interruptedField = field }
            (closedField, closing) = (field, moment)
            return false
        }
    }

    /// Tells whether a field opens that has just closed.
    ///
    /// - Parameters:
    ///   - field: The field.
    ///   - moment: When it opens.
    /// - Returns: Whether nobody can have gone into it meanwhile.
    private func isKeptOpen(_ field: UIView, at moment: ContinuousClock.Instant) -> Bool {
        guard field === closedField, let closing else { return false }
        return moment - closing < Self.reopening
    }
}
