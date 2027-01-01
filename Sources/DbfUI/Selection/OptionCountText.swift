import SwiftUI

/// The line above the options that says how many there are, and how many of them people have chosen or found.
struct OptionCountText<Value: Hashable>: View {
    /// Counts the options.
    let count: OptionCount

    /// The search in the options.
    let search: OptionSearch<Value>

    /// How many options people have chosen, or nothing if they can choose only one.
    let chosen: Int?

    /// The room above the line.
    @ScaledMetric(relativeTo: .body) private var margin = DbfTokens.Sizes.space3

    /// The room between the line and the options.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// The line.
    ///
    /// Before a search, it keeps the room of its longest words. Otherwise a choice would move the options,
    /// and a second tap in the same place would hit another one.
    var body: some View {
        ZStack(alignment: .topLeading) {
            if search.isRunning {
                Text(verbatim: count.words(found: search.found.count))
            } else {
                Text(verbatim: count.words(of: search.options.count, chosen: chosen))
                Text(verbatim: count.words(of: search.options.count, chosen: chosen.map { _ in 0 })).hidden()
            }
        }
        .dbfTextStyle(.body)
        .foregroundStyle(.dbf(.textMuted))
        .dbfReadingWidth()
        .padding(.top, margin)
        .padding(.bottom, gap)
    }
}
