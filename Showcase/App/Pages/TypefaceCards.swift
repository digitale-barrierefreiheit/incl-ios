import DbfUI
import SwiftUI

/// Cards that only inform.
struct TypefaceCards: View {
    /// A card for each typeface.
    var body: some View {
        DbfCardList {
            DbfCard("Facit") {
                Text(
                    """
                    Für alles, was gedruckt wird, etwa Flyer, Berichte und Briefe, auch in ihren \
                    PDF-Dateien.
                    """
                )
            }
            DbfCard("Inter") {
                Text("Für alles am Bildschirm, etwa Website, Apps, Präsentationen und Videos.")
            }
        }
    }
}
