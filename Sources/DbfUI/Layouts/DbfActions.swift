import SwiftUI

/// Buttons that belong together: side by side as long as they fit, otherwise below each other.
///
/// The most important button comes first.
///
/// ```swift
/// DbfActions {
///     DbfButton("Antrag absenden") { model.send() }
///     DbfButton("Entwurf speichern", variant: .secondary) { model.save() }
/// }
/// ```
///
/// The hint of a button, which says why it is not available, stands below the whole row, or directly below
/// its button if each one has a line of its own. If several buttons have the same hint, it stands there once.
public struct DbfActions<Content: View>: View {
    /// The buttons.
    private let content: Content

    /// Groups buttons.
    ///
    /// - Parameter content: The buttons, the most important one first.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    /// The buttons in their row, which finds their hints before it shows them.
    public var body: some View {
        Group(subviews: content) { buttons in
            ButtonRow { content }
                .environment(\.hintsShownByRow, buttons.compactMap(\.containerValues.visibleHint))
        }
    }
}
