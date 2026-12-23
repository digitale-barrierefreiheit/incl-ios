import SwiftUI

/// A title that opens more information below it, and closes it again.
///
/// Use it for what only some people need, such as the explanation of a word. Costs, deadlines and warnings
/// always stay visible.
///
/// ```swift
/// DbfDisclosure("Was ist eine Audiodeskription?") {
///     Text("Eine Stimme beschreibt, was im Bild zu sehen ist.")
/// }
/// ```
///
/// Several disclosures below each other form a ``DbfAccordion``.
public struct DbfDisclosure<Content: View>: View {
    /// What people find below the title.
    private let title: LocalizedStringKey

    /// Whether the content is open, if the app wants to know it.
    private let isExpanded: Binding<Bool>?

    /// What the title opens.
    private let content: () -> Content

    /// Whether the content is open, if the app does not want to know it.
    @State private var isOpen = false

    /// Creates a disclosure.
    ///
    /// - Parameters:
    ///   - title: What people find below the title. It stays the same when the content is open.
    ///   - isExpanded: Whether the content is open. Without it, the disclosure starts closed and remembers by
    ///     itself what people have opened.
    ///   - content: One to three short paragraphs or a list.
    public init(
        _ title: LocalizedStringKey,
        isExpanded: Binding<Bool>? = nil,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.isExpanded = isExpanded
        self.content = content
    }

    /// The title with a symbol, and below it the content if it is open.
    ///
    /// VoiceOver says whether it is.
    public var body: some View {
        DisclosureGroup(isExpanded: isExpanded ?? $isOpen) {
            DisclosureContent(content: content)
        } label: {
            DisclosureTitle(title: title)
        }
        .disclosureGroupStyle(DisclosureStyle())
        .takingNeededHeight()
        .dbfReadingWidth()
    }
}
