import SwiftUI

/// The title and the text of a card, one below the other.
struct CardText<Title: View, Content: View>: View {
    /// What the card is about, or where it leads.
    private let title: Title

    /// One to three sentences.
    private let content: Content

    /// What the list around the card has decided for it.
    @Environment(\.cardSetting) private var setting

    /// The room between the title and the text.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space3

    /// Creates the words of a card.
    ///
    /// - Parameters:
    ///   - content: One to three sentences.
    ///   - title: What the card is about, or where it leads.
    init(_ content: Content, @ViewBuilder title: () -> Title) {
        self.content = content
        self.title = title()
    }

    /// The words, in lines that are easy to read.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            title.dbfTextStyle(.heading4)
            content
        }
        .multilineTextAlignment(.leading)
        .dbfTextStyle(.body)
        .dbfReadingWidth()
        .modifier(ScaledMargins(margins))
    }

    /// The same room on every side.
    private var margins: EdgeInsets {
        EdgeInsets(
            top: setting.margin,
            leading: setting.margin,
            bottom: setting.margin,
            trailing: setting.margin
        )
    }
}
