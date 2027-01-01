import DbfUI
import SwiftUI

/// The dark ground of the design system.
extension View {
    /// Puts an example on dark blue, as wide as the page.
    ///
    /// - Returns: The example on its surface.
    func onEmphasis() -> some View {
        padding(DbfTokens.Sizes.space6)
            .frame(maxWidth: .infinity, alignment: .leading)
            .dbfSurface(.emphasis)
    }
}
