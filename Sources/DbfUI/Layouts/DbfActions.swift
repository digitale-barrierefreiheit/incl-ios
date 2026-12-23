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
public struct DbfActions<Content: View>: View {
    /// The buttons.
    private let content: Content

    /// The room between two buttons.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space4

    /// Groups buttons.
    ///
    /// - Parameter content: The buttons, the most important one first.
    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    /// The buttons in a row or in a column.
    ///
    /// In a row, each of them is as wide as its words need, also if it would fill a line of its own.
    public var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .top, spacing: gap) { content }.fixedSize(horizontal: true, vertical: false)
            VStack(alignment: .leading, spacing: gap) { content }
        }
    }
}
