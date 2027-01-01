import DbfUI
import SwiftUI

/// A badge of each kind, with a word for which it is made.
struct BadgeTypes: View {
    /// Whether the labels have corners instead of round ends.
    var isSquare = false

    /// The kinds below each other.
    var body: some View {
        row("Leise", badge: "Ausgebucht", type: .quiet)
        row("Betont", badge: "Abgesagt", type: .emphasis)
        row("Mit Rahmen", badge: "Abgesagt", type: .emphasisInFrame)
        row("Gefüllt", badge: "Abgesagt", type: .emphasisFilled)
        row("Fehler", badge: "Fehlgeschlagen", type: .error)
        row("Achtung", badge: "Verschoben", type: .warning)
        row("Hinweis", badge: "In Arbeit", type: .info)
        row("Erfolg", badge: "Erledigt", type: .success)
        row("Wichtig", badge: "Neu", type: .important)
    }

    /// Shows a kind of badge behind its name.
    ///
    /// - Parameters:
    ///   - name: What the kind is called.
    ///   - badge: The word on the label.
    ///   - type: The kind.
    /// - Returns: The name with the badge.
    private func row(_ name: LocalizedStringKey, badge: LocalizedStringKey, type: DbfBadgeType) -> some View {
        NameWithBadge {
            Text(name).dbfTextStyle(.body)
        } badge: {
            DbfBadge(badge, type: type, isSquare: isSquare)
        }
    }
}
