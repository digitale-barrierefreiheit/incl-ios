import DbfUI
import SwiftUI

/// Emphasis cards that stand apart, each with a point of its own, of which one leads on in its text.
struct OverlayCards: View {
    /// Reasons against tools that promise to repair a website from outside.
    var body: some View {
        DbfCardList {
            DbfCard("Störung von Hilfsmitteln", isEmphasized: true) {
                Text("Overlay-Tools können Screenreader und andere Hilfsmittel stören.")
            }
            DbfCard("Falsches Sicherheitsgefühl", isEmphasized: true) {
                DbfText(
                    markdown: """
                        Gesetzliche Vorgaben erfüllen diese Tools nicht. Welche es gibt, steht unter \\
                        [Gesetze und Normen](https://digitale-barrierefreiheit.org/wissenswertes).
                        """
                )
            }
        }
    }
}
