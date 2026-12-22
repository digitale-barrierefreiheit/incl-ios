import SwiftUI

/// Keeps lines short enough to find the start of the next one: about 70 letters.
struct ReadingWidth: ViewModifier {
    /// The width of a line, grown with the text size that people have chosen.
    @ScaledMetric(relativeTo: .body) private var width =
        DbfTokens.Measures.reading * DbfTokens.Sizes.textSizeBody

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
        modifier(ReadingWidth())
    }
}
