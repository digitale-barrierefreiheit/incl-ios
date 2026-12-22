import SwiftUI

/// The hints of several possibilities below them.
///
/// Those with the same hint share it, so it stands there once.
struct ChoiceHints: View {
    /// The hints, each once.
    private let hints: [LocalizedStringKey]

    /// The room between two hints.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Collects the hints.
    ///
    /// - Parameter hints: The hint of each possibility, if it has one.
    init(_ hints: [LocalizedStringKey?]) {
        self.hints = Self.unique(hints)
    }

    /// The hints below each other.
    ///
    /// Without any, nothing takes room.
    var body: some View {
        if !hints.isEmpty {
            VStack(alignment: .leading, spacing: gap) {
                ForEach(hints.indices, id: \.self) { HintText(hints[$0], color: .text) }
            }
        }
    }

    /// Leaves out what is missing or already there.
    ///
    /// - Parameter hints: The hint of each possibility, if it has one.
    /// - Returns: Every hint once, in the same order.
    nonisolated static func unique(_ hints: [LocalizedStringKey?]) -> [LocalizedStringKey] {
        hints.compactMap(\.self).reduce(into: []) { unique, hint in
            if !unique.contains(hint) { unique.append(hint) }
        }
    }
}
