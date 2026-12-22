import SwiftUI

/// Says what kind of notice it is and what it is about.
///
/// VoiceOver reads both together and offers them as a heading.
struct NoticeHeading: View {
    /// What the notice is about.
    let type: DbfNoticeType

    /// The words that take the place of the word for the type.
    var label: LocalizedStringKey?

    /// What has happened, in one sentence.
    var title: LocalizedStringKey?

    /// How the title is set.
    var titleStyle = DbfTextStyle.noticeTitle

    /// The room between the word and the title.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The word and the title below each other.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            NoticeLabel(type: type, word: word)
            if let title { Text(title).dbfTextStyle(titleStyle) }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(spokenWords)
        .accessibilityAddTraits(.isHeader)
    }

    /// The word for the type, or the words that take its place.
    private var word: Text {
        label.map { Text($0) } ?? Text(verbatim: type.word)
    }

    /// The word and the title in one sentence, as VoiceOver says them when a notice appears.
    private var spokenWords: Text {
        title.map { Words.remark(word, about: Text($0)) } ?? word
    }
}
