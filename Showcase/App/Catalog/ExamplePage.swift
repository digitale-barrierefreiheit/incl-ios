import DbfUI
import SwiftUI

/// The examples of a page below each other, or one of them alone.
struct ExamplePage<Content: View>: View {
    /// The examples.
    @ViewBuilder let content: Content

    /// The only example that somebody wants to see, if any.
    @Environment(\.requestedExample) private var requestedExample

    /// The examples on the background of a page.
    var body: some View {
        ScrollView {
            if requestedExample == nil {
                DbfSection { content }
            } else {
                content.dbfTextStyle(.body)
            }
        }
        .dbfSurface(.page)
    }
}
