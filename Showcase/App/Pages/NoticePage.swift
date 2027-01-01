import DbfUI
import SwiftUI

/// Messages of the app.
struct NoticePage: View {
    /// The examples.
    var body: some View {
        ExamplePage {
            Example("Mit einer Aktion", name: "notice-action") {
                DbfNotice(.error, title: "Der Antrag wurde nicht gesendet.") {
                    Text("Die Verbindung ist abgebrochen. Deine Eingaben bleiben erhalten.")
                } actions: {
                    DbfButton("Noch einmal senden", variant: .secondary) {}
                }
            }
            Example("Alle Arten", name: "notice-types") { NoticeTypes() }
            Example("Nach dem Löschen", name: "notice-deleted") { FileList() }
            Example("Nach einer Aktion", name: "notice-answer") { ApplicationForm() }
        }
    }
}
