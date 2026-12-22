import SwiftUI

/// Tells people something that they should not miss, such as that an action has worked.
///
/// ```swift
/// DbfNotice(.error, title: "Der Antrag wurde nicht gesendet.") {
///     Text("Die Verbindung ist abgebrochen. Deine Eingaben bleiben erhalten.")
/// } actions: {
///     DbfButton("Noch einmal senden", variant: .secondary) { model.send() }
/// }
/// ```
///
/// A notice never disappears by itself. If it appears after an action, call
/// ``DbfNoticeType/announce(_:isUrgent:)`` and scroll to it.
public struct DbfNotice<Content: View, Actions: View>: View {
    /// What the notice is about.
    private let type: DbfNoticeType

    /// What has happened, in one sentence.
    private let title: LocalizedStringKey?

    /// The words that take the place of the word for the type.
    private let label: LocalizedStringKey?

    /// What people can do now.
    private let content: Content

    /// The buttons or links below the text.
    private let actions: Actions

    /// The room between the parts.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a notice.
    ///
    /// - Parameters:
    ///   - type: What the notice is about. It decides the word, the symbol and the color.
    ///   - title: What has happened, in one sentence.
    ///   - label: Words that take the place of the word for the type.
    ///   - content: What people can do now, with lists if they help. A link stands in a ``DbfText``, which
    ///     underlines it.
    ///   - actions: Buttons or links below the text.
    public init(
        _ type: DbfNoticeType,
        title: LocalizedStringKey? = nil,
        label: LocalizedStringKey? = nil,
        @ViewBuilder content: () -> Content,
        @ViewBuilder actions: () -> Actions = { EmptyView() }
    ) {
        self.type = type
        self.title = title
        self.label = label
        self.content = content()
        self.actions = actions()
    }

    /// The parts of the notice below each other.
    public var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            NoticeHeading(type: type, label: label, title: title)
            content
            Group(subviews: actions) { actions in
                if !actions.isEmpty { DbfActions { actions }.padding(.top, gap) }
            }
        }
        .modifier(NoticeSurface(type: type))
    }
}
