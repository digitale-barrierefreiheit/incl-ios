import SwiftUI

/// The symbol and the word that say what kind of notice it is, so that nobody has to tell colors apart.
struct NoticeLabel: View {
    /// What the notice is about.
    let type: DbfNoticeType

    /// The word.
    let word: Text

    /// The room between the symbol and the word beside it.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The room between the symbol and the word below it.
    @ScaledMetric(relativeTo: .body) private var smallGap = DbfTokens.Sizes.space1

    /// The symbol before the word, or above it where a line has no room for both.
    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: gap) { symbolAndWord }
            VStack(alignment: .leading, spacing: smallGap) { symbolAndWord }
        }
    }

    /// The two parts.
    @ViewBuilder private var symbolAndWord: some View {
        DbfSymbol(type.icon, size: DbfTokens.Icon.scaleStatus * DbfTokens.Sizes.textSizeSmall)
            .foregroundStyle(.dbf(type.accent))
        word.dbfTextStyle(.kicker)
    }
}
