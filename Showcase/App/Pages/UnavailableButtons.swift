import DbfUI
import SwiftUI

/// Buttons that nobody can use now, with the reason below them.
struct UnavailableButtons: View {
    /// Why nobody can send the message.
    private static let reason: LocalizedStringKey = """
        Gerade gibt es keine Verbindung zum Internet. Sobald sie wieder steht, kannst du die Nachricht senden.
        """

    /// Whether another button stands beside the one that nobody can use.
    var isInRow = false

    /// The button alone, or beside one that works.
    var body: some View {
        if isInRow {
            DbfActions {
                send
                DbfButton("Entwurf speichern", variant: .secondary) {}
            }
        } else {
            send
        }
    }

    /// The button that nobody can use.
    private var send: some View {
        DbfButton("Nachricht senden", disabledReason: Self.reason) {}
    }
}
