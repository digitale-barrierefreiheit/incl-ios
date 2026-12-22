import SwiftUI

/// A kind of text in the design system.
///
/// Its size grows with the text size that people have chosen.
public enum DbfTextStyle: CaseIterable, Sendable {
    /// Legal footnotes, and nothing else.
    case fine

    /// Captions and other remarks beside the content.
    case small

    /// A short label of up to three words in capital letters, above a heading or a notice.
    case kicker

    /// Running text.
    case body

    /// The questions and labels of forms, and everything else that is as important.
    case label

    /// The words of buttons, whose lines stand close together.
    case button

    /// The title of a notice, whose lines stand close together.
    case noticeTitle

    /// Running text in Leichte Sprache, German that is easy to understand.
    case easyLanguage

    /// The paragraph that leads into a page.
    case lead

    /// A heading of the fourth level, and the title of a card or an error summary.
    case heading4

    /// A heading of the third level.
    case heading3

    /// A heading of the second level.
    case heading2

    /// The heading of a page.
    case heading1

    /// The font sizes of the design system.
    private typealias Sizes = DbfTokens.Sizes

    /// The distances from line to line.
    private typealias LineHeights = DbfTokens.LineHeights

    /// How the design system sets the text.
    var typesetting: Typesetting {
        switch self {
        case .fine:
            Typesetting(
                narrowSize: Sizes.textSizeFine,
                wideSize: Sizes.textSizeFine,
                reference: .subheadline
            )
        case .small:
            Typesetting(
                narrowSize: Sizes.textSizeSmall,
                wideSize: Sizes.textSizeSmall,
                reference: .callout
            )
        case .kicker:
            Typesetting(
                narrowSize: Sizes.textSizeSmall,
                wideSize: Sizes.textSizeSmall,
                weight: .semibold,
                tracking: DbfTokens.Tracking.caps,
                reference: .callout,
                isUppercase: true
            )
        case .body:
            Typesetting(narrowSize: Sizes.textSizeBody, wideSize: Sizes.textSizeBody)
        case .label:
            Typesetting(narrowSize: Sizes.textSizeBody, wideSize: Sizes.textSizeBody, weight: .semibold)
        case .button, .noticeTitle:
            Typesetting(
                narrowSize: Sizes.textSizeBody,
                wideSize: Sizes.textSizeBody,
                weight: .semibold,
                lineHeight: LineHeights.heading
            )
        case .easyLanguage:
            Typesetting(narrowSize: Sizes.textSizeEasyLanguage, wideSize: Sizes.textSizeEasyLanguage)
        case .lead:
            Typesetting(
                narrowSize: Sizes.textSizeLead,
                wideSize: Sizes.textSizeLead,
                lineHeight: LineHeights.lead,
                reference: .title3
            )
        case .heading4:
            Typesetting(
                narrowSize: Sizes.textSizeLead,
                wideSize: Sizes.textSizeLead,
                weight: .semibold,
                lineHeight: LineHeights.lead,
                reference: .title3
            )
        case .heading3:
            Typesetting(
                narrowSize: Sizes.textSizeMinH3,
                wideSize: Sizes.textSizeH3,
                weight: .bold,
                lineHeight: LineHeights.heading,
                reference: .title2
            )
        case .heading2:
            Typesetting(
                narrowSize: Sizes.textSizeMinH2,
                wideSize: Sizes.textSizeH2,
                weight: .bold,
                lineHeight: LineHeights.heading,
                tracking: DbfTokens.Tracking.display,
                reference: .title
            )
        case .heading1:
            Typesetting(
                narrowSize: Sizes.textSizeMinH1,
                wideSize: Sizes.textSizeH1,
                weight: .bold,
                lineHeight: LineHeights.heading,
                tracking: DbfTokens.Tracking.display,
                reference: .largeTitle
            )
        }
    }
}
