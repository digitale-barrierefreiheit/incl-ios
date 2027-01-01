import Combine
import UIKit

/// What happens in a field.
enum FieldStep {
    /// The field opens, and people can write in it.
    case begin

    /// Its text changes.
    case change

    /// The field closes.
    case end
}

/// What the system tells about fields.
extension FieldStep {
    /// What the system calls each step, in a field for a single line and in one for several.
    private static let names: [Notification.Name: FieldStep] = [
        UITextField.textDidBeginEditingNotification: .begin,
        UITextField.textDidChangeNotification: .change,
        UITextField.textDidEndEditingNotification: .end,
        UITextView.textDidBeginEditingNotification: .begin,
        UITextView.textDidChangeNotification: .change,
        UITextView.textDidEndEditingNotification: .end,
    ]

    /// Everything that the system tells about its fields.
    @MainActor
    static let news = Publishers.MergeMany(
        names.keys.map { NotificationCenter.default.publisher(for: $0) }
    )

    /// Reads what the system tells, or nothing if it is about something else.
    ///
    /// - Parameter name: What the system calls it.
    init?(_ name: Notification.Name) {
        guard let step = Self.names[name] else { return nil }
        self = step
    }
}
