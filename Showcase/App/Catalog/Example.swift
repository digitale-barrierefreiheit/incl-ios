import DbfUI
import SwiftUI

/// A part of a page that shows one use of a component.
struct Example<Content: View>: View {
    /// What the example shows.
    private let title: LocalizedStringKey

    /// The name of its picture in the manual.
    private let name: String

    /// How long the components change by themselves before they look like their picture.
    private let timeToRest: Duration

    /// Whether something in the example opens a further page.
    private let leadsToPages: Bool

    /// The components.
    private let content: Content

    /// Whether the components look like their picture.
    @State private var isAtRest = false

    /// Whether the example has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isAlone

    /// The room between two components.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space6

    /// Creates an example.
    ///
    /// - Parameters:
    ///   - title: What the example shows.
    ///   - name: The name of its picture in the manual.
    ///   - timeToRest: How long the components change by themselves before they look like their picture.
    ///   - leadsToPages: Whether something in the example opens a further page.
    ///   - content: The components.
    init(
        _ title: LocalizedStringKey,
        name: String,
        timeToRest: Duration = .zero,
        leadsToPages: Bool = false,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.name = name
        self.timeToRest = timeToRest
        self.leadsToPages = leadsToPages
        self.content = content()
    }

    /// The components below their heading, or alone with some room around them.
    ///
    /// Tests wait for the name of an example that stands alone. It appears when the components are at rest.
    var body: some View {
        if isAlone {
            if leadsToPages {
                NavigationStack { stage.toolbarVisibility(.hidden, for: .navigationBar) }
            } else {
                stage
            }
        } else {
            DbfHeading(title, level: .h2)
            components.exhibited(as: name)
        }
    }

    /// The components on a screen of their own.
    private var stage: some View {
        Stage(name: isAtRest ? name : nil) { components.padding(DbfTokens.Sizes.layoutGutterNarrow) }
            .task { isAtRest = (try? await Task.sleep(for: timeToRest)) != nil }
    }

    /// The components below each other.
    private var components: some View {
        VStack(alignment: .leading, spacing: gap) { content }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
