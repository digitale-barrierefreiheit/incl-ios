import DbfUI
import SwiftUI

/// Entries with something new, and one without.
struct BadgeCounts: View {
    /// Whether the dots are dark blue instead of yellow.
    var isQuiet = false

    /// The entries below each other.
    var body: some View {
        row("Nachrichten", new: 3)
        row("Protokolle", new: 12)
        row("Abstimmungen", new: 0)
    }

    /// Shows how much is new behind the name of an entry.
    ///
    /// - Parameters:
    ///   - name: The name.
    ///   - number: How much is new.
    /// - Returns: The name with the number.
    private func row(_ name: LocalizedStringKey, new number: Int) -> some View {
        NameWithBadge {
            Text(name).dbfTextStyle(.body)
        } badge: {
            DbfBadgeCount(number, countLabel: "\(number) neue", isQuiet: isQuiet)
        }
    }
}
