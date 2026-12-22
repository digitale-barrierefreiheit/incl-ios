import DbfUI
import SwiftUI

/// A part of a page that shows one use of a component.
struct Example<Content: View>: View {
    /// What the example shows.
    private let title: LocalizedStringKey

    /// The name of its picture in the manual.
    private let name: String

    /// The components.
    private let content: Content

    /// The only example that somebody wants to see, if any.
    @Environment(\.requestedExample) private var requestedExample

    /// Creates an example.
    ///
    /// - Parameters:
    ///   - title: What the example shows.
    ///   - name: The name of its picture in the manual.
    ///   - content: The components.
    init(_ title: LocalizedStringKey, name: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.name = name
        self.content = content()
    }

    /// The components below their heading, or alone with some room around them.
    var body: some View {
        if requestedExample == nil {
            DbfHeading(title, level: .h2)
            components.exhibited(as: name)
        } else if requestedExample == name {
            components.padding(DbfTokens.Sizes.layoutGutterNarrow).exhibited(as: name)
        }
    }

    /// The components below each other.
    private var components: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space6) { content }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
