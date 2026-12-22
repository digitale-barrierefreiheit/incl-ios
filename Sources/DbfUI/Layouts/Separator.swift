import SwiftUI

/// A thin line that sets parts of a list or of a page apart.
struct Separator: View {
    /// The line.
    ///
    /// VoiceOver skips it.
    var body: some View {
        Rectangle()
            .fill(.dbf(.border))
            .frame(height: DbfTokens.Sizes.borderHairline)
            .accessibilityHidden(true)
    }
}
