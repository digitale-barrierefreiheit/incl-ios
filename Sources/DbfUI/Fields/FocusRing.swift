import SwiftUI

/// Shows in which field people write, with the focus ring of the design system.
///
/// iOS shows only a thin caret there, which is easily overlooked. A line lies directly around the field and
/// another one around it, of which one is dark and one is bright, so that the ring stands out everywhere.
struct FocusRing: ViewModifier {
    /// Whether people write in the field now.
    let isVisible: Bool

    /// Draws the ring outside of the field, which keeps its size and its place.
    ///
    /// - Parameter content: The field on its surface.
    /// - Returns: The field, with the ring around it.
    func body(content: Content) -> some View {
        content.background {
            if isVisible {
                Rectangle().fill(.dbf(.focusOuter)).padding(-DbfTokens.Sizes.focusHalo)
                Rectangle().fill(.dbf(.focusInner)).padding(-DbfTokens.Sizes.focusOutline)
            }
        }
    }
}
