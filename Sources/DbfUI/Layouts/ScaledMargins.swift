import SwiftUI

/// Keeps words away from the edges of their surface, and further away the larger the text is.
struct ScaledMargins: ViewModifier {
    /// The distance to the upper edge.
    @ScaledMetric private var top: CGFloat

    /// The distance to the edge at which lines start.
    @ScaledMetric private var leading: CGFloat

    /// The distance to the lower edge.
    @ScaledMetric private var bottom: CGFloat

    /// The distance to the edge at which lines end.
    @ScaledMetric private var trailing: CGFloat

    /// Prepares the margins.
    ///
    /// - Parameter margins: The distances at the default text size.
    init(_ margins: EdgeInsets) {
        _top = ScaledMetric(wrappedValue: margins.top, relativeTo: .body)
        _leading = ScaledMetric(wrappedValue: margins.leading, relativeTo: .body)
        _bottom = ScaledMetric(wrappedValue: margins.bottom, relativeTo: .body)
        _trailing = ScaledMetric(wrappedValue: margins.trailing, relativeTo: .body)
    }

    /// Adds the margins.
    ///
    /// - Parameter content: The words.
    /// - Returns: The words with the room around them.
    func body(content: Content) -> some View {
        content.padding(EdgeInsets(top: top, leading: leading, bottom: bottom, trailing: trailing))
    }
}
