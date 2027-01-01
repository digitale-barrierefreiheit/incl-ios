import SwiftUI

/// What VoiceOver says about the state of a control, after its name.
extension Words {
    /// The state of a title whose content is open.
    static var expanded: String { String(localized: "aufgeklappt", bundle: .module) }

    /// The state of a title whose content is closed.
    static var collapsed: String { String(localized: "zugeklappt", bundle: .module) }

    /// The state of a button that people can press although it can do nothing now.
    ///
    /// - Parameters:
    ///   - isOn: Whether the button is on, or nothing if it starts an action.
    ///   - reason: Why it can do nothing.
    /// - Returns: The state of the button with the reason.
    static func unavailable(isOn: Bool?, because reason: Text) -> Text {
        switch isOn {
        case nil: Text("nicht verfügbar, \(reason)", bundle: .module)
        case true?: Text("eingeschaltet, nicht verfügbar, \(reason)", bundle: .module)
        case false?: Text("ausgeschaltet, nicht verfügbar, \(reason)", bundle: .module)
        }
    }
}
