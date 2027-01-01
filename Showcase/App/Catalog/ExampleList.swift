import SwiftUI

/// A list of the system that shows components in its rows, and scrolls by itself.
struct ExampleList<Content: View>: View {
    /// The rows in their groups.
    @ViewBuilder let content: Content

    /// The rows, and at their end the line that tells the tests where the example ends.
    var body: some View {
        List {
            content
            Section {
            } footer: {
                EndOfExample()
            }
        }
    }
}
