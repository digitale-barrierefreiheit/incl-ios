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

    /// Whether the example has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isAlone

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
        if isAlone {
            ScrollView {
                VStack(spacing: 0) {
                    components.padding(DbfTokens.Sizes.layoutGutterNarrow).exhibited(as: name)
                    EndOfExample()
                }
            }
            .dbfTextStyle(.body)
            .dbfSurface(.page)
        } else {
            DbfHeading(title, level: .h2)
            components.exhibited(as: name)
        }
    }

    /// The components below each other.
    private var components: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space6) { content }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
