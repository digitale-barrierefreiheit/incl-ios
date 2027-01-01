import UIKit

/// A key of a connected keyboard that leads people out of a text area.
enum WritingKey: CaseIterable {
    /// The tab key, which leads to the next field.
    case nextField

    /// The tab key together with the shift key, which leads back to the field before.
    case previousField

    /// The command by which a text takes the key, before it writes a tab.
    ///
    /// Together with the option, the control or the command key, the key belongs to the system or to the app.
    @MainActor var command: UIKeyCommand {
        let taking = UIKeyCommand(input: "\t", modifierFlags: modifiers, action: action)
        taking.wantsPriorityOverSystemBehavior = true
        return taking
    }

    /// What people hold down together with the tab key.
    private var modifiers: UIKeyModifierFlags {
        switch self {
        case .nextField: []
        case .previousField: .shift
        }
    }

    /// What the text does instead of writing a tab.
    private var action: Selector {
        switch self {
        case .nextField: #selector(UITextView.goToNextField)
        case .previousField: #selector(UITextView.goToPreviousField)
        }
    }
}
