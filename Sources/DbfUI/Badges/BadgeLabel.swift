import SwiftUI

/// A word or a number on a small label.
///
/// The label is a little higher than its words but takes no room for this, so that a line with a badge is as
/// high as every other one.
struct BadgeLabel: View {
    /// How far the label reaches beyond its words, above and below.
    ///
    /// It stays the same with larger text. Otherwise the label would cover the lines around it.
    private static let overhang = DbfTokens.Sizes.space1 * 0.8

    /// The word or the number.
    let words: Text

    /// The colors of the words, the label and its frame.
    let palette: Palette

    /// The room beside the words at the default text size.
    let margins: EdgeInsets

    /// The ends of the label that are round.
    var roundEnds = Edge.Set.horizontal

    /// Whether a bar stands before the words.
    var hasBar = false

    /// Whether the words are stronger than those before them.
    var isBold = true

    /// The font of strong words.
    @StyledFont(.small, isBold: true) private var boldFont: Font

    /// The words on their label, which is never narrower than high.
    var body: some View {
        words
            .font(isBold ? boldFont : nil)
            .dbfTextStyle(.small)
            .withoutLinks(in: palette.words)
            .modifier(ScaledMargins(margins))
            .frame(minWidth: height)
            .background { surface.padding(.vertical, -Self.overhang) }
    }

    /// The label behind the words.
    private var surface: some View {
        shape
            .fill(palette.fill)
            .overlay { shape.strokeBorder(palette.frame, lineWidth: palette.frameWidth) }
            .overlay(alignment: .leading) {
                if hasBar { Rectangle().fill(palette.words).frame(width: DbfTokens.Sizes.borderAccent) }
            }
    }

    /// The outline of the label.
    private var shape: RoundedEnds {
        RoundedEnds(roundEnds, radius: height / 2)
    }

    /// The height of a label with one line of words.
    ///
    /// The half of it is the radius of a round end, also of a higher label.
    private var height: CGFloat {
        _boldFont.height(ofLines: 1) + 2 * Self.overhang
    }
}
