import SwiftUI

/// Keeps lines as short as the design system wants them, also with large text.
struct LineWidth: ViewModifier {
    /// The width of a line, grown with the text size that people have chosen.
    @ScaledMetric private var width: CGFloat

    /// Prepares the width.
    ///
    /// - Parameter measure: The width as a multiple of the size of running text.
    init(_ measure: CGFloat) {
        _width = ScaledMetric(wrappedValue: measure * DbfTokens.Sizes.textSizeBody, relativeTo: .body)
    }

    /// Limits the width.
    ///
    /// - Parameter content: The texts or fields.
    /// - Returns: The content, which fills narrower screens.
    func body(content: Content) -> some View {
        content.frame(maxWidth: width, alignment: .leading)
    }
}

/// Lines that are easy to read.
extension View {
    /// Keeps texts and fields as narrow as lines that are easy to read, on every screen.
    ///
    /// - Returns: The view, at most about 70 letters wide.
    public func dbfReadingWidth() -> some View {
        modifier(LineWidth(DbfTokens.Measures.reading))
    }
}
