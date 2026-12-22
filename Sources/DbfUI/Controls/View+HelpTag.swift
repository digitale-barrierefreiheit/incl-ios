import SwiftUI

/// Names for people who use a pointer.
extension View {
    /// Shows the name of a control below a pointer, where the system knows help tags.
    ///
    /// - Parameters:
    ///   - name: The name.
    ///   - isNeeded: Whether the control shows only a symbol.
    /// - Returns: The control with its help tag.
    @ViewBuilder func helpTag(_ name: LocalizedStringKey, isNeeded: Bool) -> some View {
        if isNeeded {
            help(name)
        } else {
            self
        }
    }
}
