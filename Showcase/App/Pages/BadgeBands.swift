import DbfUI
import SwiftUI

/// Headings with a badge on both surfaces of a band.
struct BadgeBands: View {
    /// The bands below each other.
    var body: some View {
        VStack(spacing: 0) {
            band(isEmphasized: false)
            band(isEmphasized: true)
        }
    }

    /// Shows a band with an event whose day has changed.
    ///
    /// - Parameter isEmphasized: Whether the band is dark blue.
    /// - Returns: The band.
    private func band(isEmphasized: Bool) -> some View {
        DbfBand(isEmphasized: isEmphasized) {
            heading("Kochkurs für alle") { DbfBadge("Ausgebucht") }
            heading("Reparatur-Café") { DbfBadge("Abgesagt", type: .emphasis) }
            heading("Lesekreis") { DbfBadge("Verschoben", type: .warning) }
            heading("Protokolle") { DbfBadgeCount(2, countLabel: "2 neue") }
        }
    }

    /// Shows a heading with its badge, of which VoiceOver makes one heading.
    ///
    /// - Parameters:
    ///   - title: The heading.
    ///   - badge: The badge.
    /// - Returns: Both of them.
    private func heading(_ title: LocalizedStringKey, @ViewBuilder badge: () -> some View) -> some View {
        NameWithBadge {
            DbfHeading(title, level: .h3)
        } badge: {
            badge()
        }
        .accessibilityAddTraits(.isHeader)
    }
}
