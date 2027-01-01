import SwiftUI

/// Values that people change with a control.
extension Binding {
    /// Tells when a control changes the value.
    ///
    /// Nobody hears of it when the app changes the value, such as back to what it was.
    ///
    /// - Parameter action: What happens right before the value changes.
    /// - Returns: The same value.
    @MainActor
    func onChange(_ action: @escaping @MainActor () -> Void) -> Binding {
        Binding { @MainActor in
            wrappedValue
        } set: { @MainActor newValue, transaction in
            action()
            self.transaction(transaction).wrappedValue = newValue
        }
    }

    /// Tells what has become of the value that a control has changed.
    ///
    /// Nobody hears of it when the app changes the value.
    ///
    /// - Parameter action: What happens right after the change, before anything on the page follows it.
    /// - Returns: The same value.
    @MainActor
    func afterChange(_ action: @escaping @MainActor () -> Void) -> Binding {
        Binding { @MainActor in
            wrappedValue
        } set: { @MainActor newValue, transaction in
            self.transaction(transaction).wrappedValue = newValue
            action()
        }
    }
}
