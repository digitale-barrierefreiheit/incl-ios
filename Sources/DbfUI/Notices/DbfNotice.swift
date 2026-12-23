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
/// A notice never disappears by itself. One that appears after an action gets an `announcement`: VoiceOver
/// then reads its title, and the page scrolls to the button and to the notice.
///
/// ```swift
/// if model.hasFailed {
///     DbfNotice(.error, title: "Der Antrag wurde nicht gesendet.", announcement: .assertive) {
///         Text("Die Verbindung ist abgebrochen. Deine Eingaben bleiben erhalten.")
///     }
/// }
/// ```
public struct DbfNotice<Content: View, Actions: View>: View {
    /// What the notice is about.
    private let type: DbfNoticeType

    /// What has happened, in one sentence.
    private let title: Text?

    /// The words that take the place of the word for the type.
    private let label: Text?

    /// What VoiceOver says when the notice appears, or nothing if it is a part of the page.
    private let announcement: Announcement?

    /// Whether the notice appears by itself.
    private let isUnprompted: Bool

    /// What people can do now.
    private let content: Content

    /// The buttons or links below the text.
    private let actions: Actions

    /// The room between the parts.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Creates a notice that is a part of the page.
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
        self.title = title.map { Text($0) }
        self.label = label.map { Text($0) }
        announcement = nil
        isUnprompted = false
        self.content = content()
        self.actions = actions()
    }

    /// Creates a notice that appears while people use the app, such as after an action.
    ///
    /// VoiceOver reads its title. If the notice answers an action, the page scrolls to the control at which
    /// the action has begun, and then to the notice. Both happen again whenever the title changes. The page
    /// stays where it is if people have scrolled or written meanwhile.
    ///
    /// - Parameters:
    ///   - type: What the notice is about. It decides the word, the symbol and the color.
    ///   - title: What has happened, in one sentence. After another attempt, it says which one it was.
    ///   - label: Words that take the place of the word for the type.
    ///   - announcement: How VoiceOver reads the title.
    ///   - isUnprompted: Whether the notice appears by itself, such as when the connection breaks while
    ///     people write. The page then never scrolls.
    ///   - content: What people can do now, with lists if they help. A link stands in a ``DbfText``, which
    ///     underlines it.
    ///   - actions: Buttons or links below the text.
    public init(
        _ type: DbfNoticeType,
        title: LocalizedStringResource,
        label: LocalizedStringResource? = nil,
        announcement: DbfNoticeAnnouncement,
        isUnprompted: Bool = false,
        @ViewBuilder content: () -> Content,
        @ViewBuilder actions: () -> Actions = { EmptyView() }
    ) {
        self.type = type
        self.title = Text(title)
        self.label = label.map { Text($0) }
        self.announcement = announcement.announcement(
            of: String(localized: title),
            as: label.map { String(localized: $0) } ?? type.word
        )
        self.isUnprompted = isUnprompted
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
        .modifier(NoticeArrival(announcement: announcement, isUnprompted: isUnprompted))
    }
}
