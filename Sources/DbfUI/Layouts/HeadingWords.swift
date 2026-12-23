import SwiftUI
import UIKit

/// The words of a heading, where a long one goes on in the next line after a hyphen.
///
/// The system knows between which parts a word may break, but it helps only texts in one of its own text
/// styles. All others break between any two letters. On the other hand, it no longer avoids a single word in
/// the last line then. That is why only headings with a hyphen are set this way.
struct HeadingWords: View {
    /// A character that nobody sees, in the style of the system for titles.
    ///
    /// The style of the first character counts for the whole text, so the words behind it keep the typeface
    /// of the design system. It never stands in a line of its own and does not make the line higher.
    private static let signOfTitles = Text(verbatim: "\u{2060}")
        .font(Font(UIFont(descriptor: .preferredFontDescriptor(withTextStyle: .title1), size: 1) as CTFont))
        .tracking(0)

    /// The words.
    let words: LocalizedStringKey

    /// How the design system sets the words.
    let style: DbfTextStyle

    /// The language of the app, whose rules apply to its words, whatever language the device has.
    @Environment(\.locale) private var locale

    /// The words, which VoiceOver reads as somebody has written them.
    var body: some View {
        Text("\(Self.signOfTitles)\(Text(words))")
            .typesettingLanguage(locale.language)
            .textRenderer(HyphenRoom())
            .overlayPreferenceValue(Text.LayoutKey.self, alignment: .topLeading) { texts in
                if texts.allSatisfy(\.layout.breaksOnlyBetweenWords) { wholeWords }
            }
            .dbfTextStyle(style)
            .foregroundStyle(.dbf(.heading))
            .takingNeededHeight()
            .accessibilityLabel(Text(words))
            .accessibilityAddTraits(.isHeader)
    }

    /// The words as in any other text, which take the place of the others as long as none needs a hyphen.
    private var wholeWords: some View {
        Text(words)
            .takingNeededHeight()
            .accessibilityHidden(true)
    }
}
