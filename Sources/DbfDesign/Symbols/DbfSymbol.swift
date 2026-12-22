import SwiftUI

/// A symbol beside words.
///
/// It takes their color and grows with them.
///
/// VoiceOver skips it, because the words already say what it means.
public struct DbfSymbol: View {
    /// What the symbol means.
    private let icon: DbfIcon

    /// The width and the height of the drawing.
    @ScaledMetric private var size: CGFloat

    /// Shows a symbol beside running text or beside the words of a button.
    ///
    /// - Parameter icon: What the symbol means.
    public init(_ icon: DbfIcon) {
        self.init(icon, size: DbfTokens.Icon.scaleDefault * DbfTokens.Sizes.textSizeBody)
    }

    /// Shows a symbol in a size of its own.
    ///
    /// - Parameters:
    ///   - icon: What the symbol means.
    ///   - size: The width and the height at the default text size.
    package init(_ icon: DbfIcon, size: CGFloat) {
        self.icon = icon
        _size = ScaledMetric(wrappedValue: size, relativeTo: .body)
    }

    /// The symbol of the system or the drawing of the design system.
    public var body: some View {
        if icon.systemName == nil {
            Drawing(name: icon.rawValue, size: size)
        } else {
            Image(dbf: icon).accessibilityHidden(true)
        }
    }
}
