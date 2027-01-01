import SwiftUI

/// What a button learns from the toolbar in which it stands.
extension EnvironmentValues {
    /// How the toolbar looks, or nothing outside of one.
    var toolbar: ToolbarStyle? {
        get { self[ToolbarKey.self] }
        set { self[ToolbarKey.self] = newValue }
    }
}

/// Names how a toolbar looks for the buttons in it.
private struct ToolbarKey: PageBoundKey {
    /// Outside of a toolbar, there is nothing to know.
    static let defaultValue: ToolbarStyle? = nil
}
