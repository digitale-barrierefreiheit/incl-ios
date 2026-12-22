import SwiftUI

/// Finds out whether a group of possibilities would leave people without help.
struct ChoiceCheck<Value: Hashable> {
    /// The possibilities.
    let choices: [Choice<Value>]

    /// The hint for the whole group.
    let hint: LocalizedStringKey?

    /// Whether people can use the group.
    let isEnabled: Bool

    /// Whether people see that they cannot choose something, but not why.
    var isUnexplained: Bool {
        isEnabled ? choices.contains { $0.isDisabled && $0.hint == nil } : hint == nil
    }

    /// Whether some possibilities have a symbol and others have none.
    var hasMixedIcons: Bool {
        Set(choices.map { $0.icon == nil }).count > 1
    }

    /// Whether the chosen possibility is the one that people cannot choose, although they can use the group.
    ///
    /// - Parameter chosen: What people have chosen.
    /// - Returns: `true` if the choice would be out of reach.
    func isOutOfReach(_ chosen: Value) -> Bool {
        isEnabled && choices.contains { $0.isDisabled && $0.value == chosen }
    }
}
