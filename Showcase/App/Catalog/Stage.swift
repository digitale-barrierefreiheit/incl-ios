import DbfUI
import SwiftUI

/// The screen for an example that stands alone.
struct Stage<Content: View>: View {
    /// The name of the picture in the manual, or nothing as long as the example does not look like it.
    let name: String?

    /// The example, which may reach from one edge of the screen to the other.
    @ViewBuilder let content: Content

    /// The example, and below it the line that tells the tests where it ends.
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                content.exhibited(as: name)
                EndOfExample()
            }
        }
        .dbfTextStyle(.body)
        .dbfSurface(.page)
    }
}
