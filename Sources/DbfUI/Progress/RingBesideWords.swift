import SwiftUI

/// A goal with the ring of the logo before its number and its words.
///
/// Where the longest word has no room beside the ring, all of them stand below it.
struct RingBesideWords: View {
    /// How many of the nine segments are full.
    let fullSegments: Int

    /// What is reached, with its unit.
    let value: String

    /// How much it shall be, and what for.
    let label: String

    /// The font of the number, whose size decides on that of the ring.
    @StyledFont(.figure) private var numberFont: Font

    /// The room between the ring and the words beside it.
    @ScaledMetric(relativeTo: .body) private var gapBeside = DbfTokens.Sizes.space6

    /// The room between the ring and the words below it.
    @ScaledMetric(relativeTo: .body) private var gapBelow = DbfTokens.Sizes.space4

    /// Both beside each other or, if that does not fit, below each other.
    ///
    /// Side by side, the least that the words ask for is the room for the longest one.
    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: gapBeside) {
                ring
                ZStack {
                    LongestWord(of: value).typeset(as: .figure)
                    LongestWord(of: label).dbfTextStyle(.body)
                    words.frame(idealWidth: 0, maxWidth: .infinity, alignment: .leading)
                }
            }
            VStack(alignment: .leading, spacing: gapBelow) {
                ring
                words
            }
        }
    }

    /// The ring, about as high as the number and the first line below it.
    private var ring: some View {
        let size = DbfTokens.Layout.goalRingShare * _numberFont.size
        return GoalRing(fullSegments: fullSegments).frame(width: size, height: size)
    }

    /// The number, and what people want to reach.
    private var words: some View {
        GoalWords(value: value, label: label) {}
    }
}
