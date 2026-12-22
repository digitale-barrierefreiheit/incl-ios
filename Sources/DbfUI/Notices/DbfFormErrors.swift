import Foundation

/// The errors that a check has found after somebody has sent a form.
///
/// Create them anew whenever somebody sends the form, and keep them until the next time:
///
/// ```swift
/// errors = DbfFormErrors([
///     (.email, "Gib deine E-Mail-Adresse ein."),
///     (.participation, "Wähle, wie du teilnimmst."),
/// ])
/// ```
///
/// Each field takes its own message, such as `errors[.email]`. ``DbfErrorSummary`` shows all of them.
public struct DbfFormErrors<Field: Hashable> {
    /// The errors in the order of the fields.
    let all: [FormError<Field>]

    /// Tells a check from the one before, even if both have found the same errors.
    let check = UUID()

    /// Whether everything is right.
    public var isEmpty: Bool { all.isEmpty }

    /// Collects the errors of a check.
    ///
    /// - Parameter messages: The fields in the order of the form, each with a message that says what people
    ///   have to do. The word „Fehler:“ comes by itself.
    public init(_ messages: [(Field, String)] = []) {
        all = messages.map { FormError(field: $0, message: $1) }
    }

    /// The message about a field.
    ///
    /// - Parameter field: The field.
    /// - Returns: What people have to do, or nothing if the answer is right.
    public subscript(_ field: Field) -> String? {
        all.first { $0.field == field }?.message
    }
}

/// The errors may move from one task to another if their fields may.
extension DbfFormErrors: Sendable where Field: Sendable {}
