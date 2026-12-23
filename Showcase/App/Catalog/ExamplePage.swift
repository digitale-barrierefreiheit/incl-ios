import DbfUI
import SwiftUI

/// The examples of a page below each other.
struct ExamplePage<Content: View>: View {
    /// The examples.
    @ViewBuilder let content: Content

    /// Whether each example has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The examples on the background of a page, or nothing but the examples if each stands alone.
    var body: some View {
        if isExampleAlone {
            content
        } else {
            ScrollView {
                DbfSection { content }
            }
            .dbfSurface(.page)
        }
    }
}
