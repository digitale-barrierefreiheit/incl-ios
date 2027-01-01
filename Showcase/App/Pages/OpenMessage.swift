import DbfUI
import SwiftUI

/// A message, and above it the buttons with which people answer it or put it away.
struct OpenMessage: View {
    /// Whether somebody has deleted the message.
    @State private var isDeleted = false

    /// Whether VoiceOver reads the notice that takes the place of the message.
    @AccessibilityFocusState private var isNoticeRead: Bool

    /// The message, or what has become of it.
    var body: some View {
        if isDeleted {
            DbfNotice(.success, title: "Die Nachricht „Wer bringt Kuchen mit?“ ist gelöscht.") {
                Text("Sie liegt noch 30\u{00A0}Tage im Papierkorb.")
            } actions: {
                DbfButton("Rückgängig machen", variant: .secondary, direction: .backward) {
                    isDeleted = false
                }
            }
            .accessibilityFocused($isNoticeRead)
            .onAppear { isNoticeRead = true }
        } else {
            VStack(alignment: .leading, spacing: DbfTokens.Sizes.space4) {
                actions
                DbfHeading("Wer bringt Kuchen mit?", level: .h3)
                Text("Hallo zusammen, für das Sommerfest suchen wir noch drei Menschen, die Kuchen backen.")
            }
        }
    }

    /// The buttons, of which the one that deletes stands by itself at the end.
    private var actions: some View {
        DbfToolbar("Aktionen für die Nachricht", look: .inBlocks, labels: .words) {
            DbfToolbarGroup {
                DbfToolbarButton("Antworten") {}
                DbfToolbarButton("Weiterleiten") {}
            }
            DbfToolbarGroup {
                DbfToolbarButton("Archivieren") {}
            }
            DbfToolbarGroup {
                DbfToolbarButton("Löschen") { isDeleted = true }
            }
        }
    }
}
