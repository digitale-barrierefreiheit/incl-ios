import SwiftUI
import os

/// Tells developers in the console how to correct the use of a component.
///
/// An app for people stays silent.
struct DeveloperWarnings: ViewModifier {
    /// The part of the console that belongs to this library.
    private static let console = Logger(subsystem: "org.digitale-barrierefreiheit.ui", category: "misuse")

    /// What is wrong.
    let misuses: [Misuse]

    /// Watches the component.
    ///
    /// - Parameter content: The component.
    /// - Returns: The component as it is.
    func body(content: Content) -> some View {
        content.onChange(of: misuses, initial: true, warn)
    }

    /// Writes every misuse into the console.
    private func warn() {
        #if DEBUG
            for misuse in misuses {
                Self.console.warning("\(misuse.rawValue, privacy: .public)")
            }
        #endif
    }
}

/// Warnings about the use of a component.
extension View {
    /// Warns developers while they test their app.
    ///
    /// - Parameter misuses: What is wrong with the use of this component.
    /// - Returns: The component as it is.
    func warnsDevelopers(about misuses: [Misuse]) -> some View {
        modifier(DeveloperWarnings(misuses: misuses))
    }
}
