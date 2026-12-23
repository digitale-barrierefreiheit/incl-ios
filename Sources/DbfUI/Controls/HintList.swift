import SwiftUI

/// The hints of several controls below them.
///
/// Those with the same hint share it, so it stands there once.
struct HintList: View {
    /// The hints, each once.
    private let hints: [LocalizedStringKey]

    /// The room between two hints.
    @ScaledMetric(relativeTo: .body) private var gap = DbfTokens.Sizes.space2

    /// Collects the hints.
    ///
    /// - Parameters:
    ///   - hints: The hint of each control, if it has one.
    ///   - others: The hints that already stand somewhere else.
    init(_ hints: [LocalizedStringKey?], except others: [LocalizedStringKey] = []) {
        self.hints = Self.unique(hints).filter { !others.contains($0) }
    }

    /// The hints below each other.
    ///
    /// Without any, nothing takes room.
    var body: some View {
        if !hints.isEmpty {
            VStack(alignment: .leading, spacing: gap) {
                ForEach(hints.indices, id: \.self) { HintText(hints[$0]) }
            }
            .layoutValue(key: IsHint.self, value: true)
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

    /// Finds the hints that several controls have.
    ///
    /// - Parameter hints: The hint of each control, if it has one.
    /// - Returns: Each of these hints once, in the same order.
    nonisolated static func shared(by hints: [LocalizedStringKey?]) -> [LocalizedStringKey] {
        unique(hints).filter { hint in hints.count { $0 == hint } > 1 }
    }
}
