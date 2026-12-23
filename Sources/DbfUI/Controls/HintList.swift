import SwiftUI

/// The hints of several controls below them.
///
/// Those with the same hint share it, so it stands there once.
struct HintList: View {
    /// The hints, each once.
    private let hints: [LocalizedStringKey]

    /// The room between two hints.
    @ScaledMetric private var gap: CGFloat

    /// Collects the hints.
    ///
    /// - Parameters:
    ///   - hints: The hint of each control, if it has one.
    ///   - gap: The room between two hints, at the default text size.
    init(_ hints: [LocalizedStringKey?], gap: CGFloat = DbfTokens.Sizes.space2) {
        self.hints = Self.unique(hints)
        _gap = ScaledMetric(wrappedValue: gap, relativeTo: .body)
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
    /// - Parameter hints: The hint of each control, if it has one.
    /// - Returns: Every hint once, in the same order.
    nonisolated static func unique(_ hints: [LocalizedStringKey?]) -> [LocalizedStringKey] {
        hints.compactMap(\.self).reduce(into: []) { unique, hint in
            if !unique.contains(hint) { unique.append(hint) }
        }
    }
}
