import SwiftUI
import TipKit

/// The words of a tip and the button that closes it for good.
struct TipContent: View {
    /// The words of the tip.
    let configuration: TipViewStyleConfiguration

    /// Whether long words need the room of the button to stay whole.
    @Environment(\.isRoomScarce) private var isRoomScarce

    /// The room around the words.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space4

    /// The room between two texts.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space1

    /// The words with the button at the end of their first line, or below them where a line has little room.
    ///
    /// The arrow that iOS draws in the middle still points at what stands below, because the tip is not wider
    /// than our callout on websites.
    var body: some View {
        arrangement {
            words
            DbfIconButton(.close, label: "\(Words.closeTip)") {
                configuration.tip.invalidate(reason: .tipClosed)
            }
        }
        .accessibilityElement(children: .contain)
        .modifier(LineWidth(DbfTokens.Measures.setting))
        .takingNeededHeight()
    }

    /// The title, one or two sentences and, for whoever wants to know more, the actions.
    ///
    /// VoiceOver reads all of them before the button, which begins higher than the title.
    private var words: some View {
        VStack(alignment: .leading, spacing: gap) {
            configuration.title?.dbfTextStyle(.label)
            configuration.message?.dbfTextStyle(.body)
            ForEach(configuration.actions) { action in
                ActionButton(action: action.handler, label: action.label)
                    .buttonStyle(.dbfQuiet)
                    .alignedByItsWord()
            }
        }
        .foregroundStyle(.dbf(.text))
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(margin)
        .accessibilityElement(children: .contain)
        .accessibilitySortPriority(1)
    }

    /// The button beside the words or below them.
    private var arrangement: AnyLayout {
        isRoomScarce
            ? AnyLayout(VStackLayout(alignment: .trailing, spacing: 0))
            : AnyLayout(HStackLayout(alignment: .top, spacing: 0))
    }
}
