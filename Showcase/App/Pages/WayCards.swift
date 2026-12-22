import DbfUI
import SwiftUI

/// Emphasis cards that are the parts of one whole.
struct WayCards: View {
    /// A card for each way in which the association reaches its aims.
    var body: some View {
        DbfCardList(isJoined: true) {
            DbfCard("Aufklären", isEmphasized: true) {
                Text("Wir schaffen Bewusstsein für digitale Barrieren.")
            }
            DbfCard("Vernetzen", isEmphasized: true) {
                Text("Wir bringen Menschen und Organisationen zusammen.")
            }
            DbfCard("Beraten", isEmphasized: true) {
                Text("Wir unterstützen Verwaltungen, Bildungseinrichtungen und Initiativen.")
            }
            DbfCard("Verändern", isEmphasized: true) {
                Text("Wir machen Barrierefreiheit zum Thema, wo sie bisher übersehen wurde.")
            }
        }
    }
}
