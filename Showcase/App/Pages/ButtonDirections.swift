import DbfUI
import SwiftUI

/// Buttons that lead forward, backward or nowhere.
struct ButtonDirections: View {
    /// The steps of a form, and below them actions without a direction.
    var body: some View {
        DbfActions {
            DbfButton("Zurück zu deinen Angaben", variant: .secondary, direction: .backward) {}
            DbfButton("Weiter zur Übersicht") {}
        }
        DbfActions {
            DbfButton("Alle auswählen", variant: .secondary, direction: .none) {}
            DbfButton("Filter zurücksetzen", variant: .quiet, direction: .none) {}
        }
    }
}
