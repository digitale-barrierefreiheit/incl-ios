import SwiftUI

/// A card in a ``DbfCardList``.
///
/// It informs, points something out, or leads to another place as a whole.
///
/// All cards of a list are of the same kind. A link in the text of a card that leads nowhere itself stands in
/// a ``DbfText``, which underlines it.
public struct DbfCard<Content: View>: View {
    /// What the card is about, or where it leads.
    private let title: LocalizedStringKey

    /// Whether the card is dark blue and points something out.
    private let isEmphasized: Bool

    /// The address to which the card leads.
    private let destination: URL?

    /// Whether people have to sign in to see where the card leads.
    private let isSignInRequired: Bool

    /// One to three sentences.
    private let content: Content

    /// Creates a card.
    ///
    /// - Parameters:
    ///   - title: What the card is about, or where it leads.
    ///   - isEmphasized: Whether the card is dark blue and points something out. It then leads nowhere.
    ///   - destination: The address to which the card leads. The whole card is the target.
    ///   - isSignInRequired: Whether people have to sign in to see where the card leads.
    ///   - content: One to three sentences.
    public init(
        _ title: LocalizedStringKey,
        isEmphasized: Bool = false,
        destination: URL? = nil,
        isSignInRequired: Bool = false,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.isEmphasized = isEmphasized
        self.destination = destination
        self.isSignInRequired = isSignInRequired
        self.content = content()
    }

    /// The card, which tells its list what it is for.
    public var body: some View {
        card
            .containerValue(\.cardKind, kind)
            .warnsDevelopers(about: Misuse.found([.emphasizedLink: isEmphasized && destination != nil]))
    }

    /// The card for its purpose.
    @ViewBuilder private var card: some View {
        if let destination, kind == .link {
            LinkCard(
                title: title,
                destination: destination,
                isSignInRequired: isSignInRequired,
                content: content
            )
        } else {
            InformingCard(title: title, isEmphasized: isEmphasized, content: content)
        }
    }

    /// What the card is for.
    private var kind: CardKind {
        if isEmphasized { return .emphasis }
        return destination == nil ? .plain : .link
    }
}
