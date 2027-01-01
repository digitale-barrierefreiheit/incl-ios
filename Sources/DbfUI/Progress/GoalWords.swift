import SwiftUI

/// How much of a goal people have reached, as a large number, and what they want to reach.
struct GoalWords<Bar: View>: View {
    /// How much the number shrinks at most, so that it stays whole on a narrow screen.
    private static var smallestScale: CGFloat { 0.5 }

    /// How many letters a short unit has at most, such as „km“ or „Std“.
    private static var shortUnit: Int { 3 }

    /// What is reached, with its unit.
    let value: String

    /// How much it shall be, and what for.
    let label: String

    /// What stands between the number and the words.
    @ViewBuilder let bar: Bar

    /// The room between the parts.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// How many lines the number gets, at most one for each word, so that none breaks.
    ///
    /// A short unit such as „€“ stays with its number, which gets smaller if need be.
    var lines: Int {
        let words = value.split(separator: " ")
        let endsWithShortUnit = words.count > 1 && words.last.map { $0.count <= Self.shortUnit } == true
        return words.count - (endsWithShortUnit ? 1 : 0)
    }

    /// The parts below each other.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            Text(verbatim: value)
                .typeset(as: .figure)
                .foregroundStyle(.dbf(.heading))
                .lineLimit(lines)
                .minimumScaleFactor(Self.smallestScale)
            bar
            Text(verbatim: label).dbfTextStyle(.body).foregroundStyle(.dbf(.text))
        }
    }
}
