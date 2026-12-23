import DbfUI
import SwiftUI

/// Cards with the next events of the association.
struct EventCards: View {
    /// A card for each event.
    var body: some View {
        DbfCardList {
            DbfCard("Mitgliederversammlung") {
                Text("Am 18.\u{00A0}März um 18\u{00A0}Uhr, in Nürnberg und per Videotelefonie")
            }
            DbfCard("Barrierefreie PDFs in der Praxis") {
                Text("Am 22.\u{00A0}April um 17\u{00A0}Uhr, nur per Videotelefonie")
            }
        }
    }
}
