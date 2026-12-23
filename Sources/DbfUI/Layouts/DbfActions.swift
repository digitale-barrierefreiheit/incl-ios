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
/// The hints of toggle buttons stand below the whole row. If several of them have the same one, it stands
/// there once.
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
                .environment(\.hintsBelowRow, buttons.compactMap(\.containerValues.visibleHint))
        }
    }
}
