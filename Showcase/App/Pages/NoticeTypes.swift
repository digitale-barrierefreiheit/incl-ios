import DbfUI
import SwiftUI

/// A notice of each type.
struct NoticeTypes: View {
    /// The notices below each other.
    var body: some View {
        DbfNotice(.warning, title: "Du löschst dein Konto.") {
            Text(
                """
                Deine Anmeldungen zu Veranstaltungen werden ebenfalls gelöscht. Das lässt sich nicht \
                rückgängig machen.
                """
            )
        }
        DbfNotice(.info, title: "Du kannst den Antrag auch auf Papier stellen.") {
            DbfText(
                markdown: """
                    Lade den [Mitgliedsantrag (PDF, 96\u{202F}KB)]\
                    (https://digitale-barrierefreiheit.org/files/mitgliedsantrag.pdf) herunter und schick \
                    ihn unterschrieben an den Vorstand.
                    """
            )
        }
        DbfNotice(.success, title: "Dein Antrag ist angekommen.") {
            Text("Der Vorstand entscheidet darüber.")
        }
        DbfNotice(.important, title: "Die Mitgliederversammlung ist verlegt.") {
            Text("Sie findet am 18.\u{00A0}März um 18\u{00A0}Uhr statt.")
        }
    }
}
