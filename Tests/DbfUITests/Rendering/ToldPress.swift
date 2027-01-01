import UIKit

/// A press of a key, as a test tells it.
final class ToldPress: UIPress {
    /// The key.
    private let toldKey: UIKey

    /// Creates a press.
    ///
    /// - Parameter key: The key.
    init(of key: UIKey) {
        toldKey = key
        super.init()
    }

    /// The key that people have pressed.
    override var key: UIKey? { toldKey }
}

/// The return key of a connected keyboard.
final class ReturnKey: UIKey {
    /// The place of the key on every keyboard.
    override var keyCode: UIKeyboardHIDUsage { .keyboardReturnOrEnter }

    /// What the key writes.
    override var characters: String { "\r" }

    /// What the key writes by itself.
    override var charactersIgnoringModifiers: String { "\r" }

    /// Nothing that people hold down with it.
    override var modifierFlags: UIKeyModifierFlags { [] }
}

/// The keys of a connected keyboard in a text, as the system tells them.
extension UITextView {
    /// Whether the tab key does something else here than to write a tab.
    var takesTheTabKey: Bool {
        keyCommands?.contains { $0.input == "\t" } == true
    }

    /// Lets a key go down and up again.
    ///
    /// - Parameters:
    ///   - key: The key.
    ///   - action: What happens while the key is down.
    func press(_ key: UIKey, whileDown action: () -> Void = {}) {
        let press = ToldPress(of: key)
        pressesBegan([press], with: nil)
        action()
        pressesEnded([press], with: nil)
    }
}
