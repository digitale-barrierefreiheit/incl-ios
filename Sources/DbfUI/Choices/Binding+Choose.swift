import SwiftUI

/// Choices on their way to the app.
extension Binding where Value: Equatable {
    /// Hands over what people have chosen, if it is something else than before.
    ///
    /// An app may load something anew after a choice. Nobody expects that who presses the chosen one again.
    ///
    /// - Parameter value: What people have chosen.
    @MainActor func choose(_ value: Value) {
        if value != wrappedValue { wrappedValue = value }
    }
}
