import SwiftUI

/// A thin line that sets parts of a list or of a page apart.
struct Separator: View {
    /// The color of the line.
    var color = DbfColorRole.border

    /// The line.
    ///
    /// VoiceOver skips it.
    var body: some View {
        Rectangle()
            .fill(.dbf(color))
            .frame(height: DbfTokens.Sizes.borderHairline)
            .accessibilityHidden(true)
    }
}
