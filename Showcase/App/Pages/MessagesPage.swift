import DbfUI
import SwiftUI

/// The first page of the area with messages, which says at once how many are new.
struct MessagesPage: View {
    /// How many messages nobody has read yet.
    @Binding var unread: Int

    /// What is new, and a button that settles all of it.
    var body: some View {
        ScrollView {
            DbfSection {
                DbfHeading("Nachrichten", level: .h1)
                if unread > 0 {
                    Text("Du hast \(unread) neue Nachrichten.")
                    DbfButton("Alle als gelesen markieren", variant: .secondary) { unread = 0 }
                } else {
                    DbfNotice(
                        .success,
                        title: "Du hast alle Nachrichten gelesen.",
                        announcement: .polite
                    ) {}
                }
            }
        }
        .dbfSurface(.page)
    }
}
