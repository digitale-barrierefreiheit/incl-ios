import SwiftUI

/// The names of what people have chosen, each in a line of its own.
///
/// Between two long names, nobody would find a comma.
struct ChosenNames: View {
    /// The names.
    let names: [Text]

    /// The room between two names, which is larger than the one between two lines of the same name.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space3

    /// The names below each other.
    var body: some View {
        VStack(alignment: .leading, spacing: gap) {
            ForEach(names.indices, id: \.self) { names[$0] }
        }
        .multilineTextAlignment(.leading)
    }
}
