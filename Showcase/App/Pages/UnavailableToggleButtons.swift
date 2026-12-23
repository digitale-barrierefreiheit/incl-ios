import DbfUI
import SwiftUI

/// Toggle buttons that nobody can use now, with the reasons below their rows.
struct UnavailableToggleButtons: View {
    /// Why people can turn on neither bold nor italic letters.
    private static let reason: LocalizedStringKey =
        "Du bist in einer Überschrift. Überschriften sind immer fett und nie kursiv."

    /// Whether the video shows captions.
    @State private var showsCaptions = true

    /// One button beside another that works, and two buttons with the same reason.
    var body: some View {
        DbfActions {
            DbfToggleButton("Untertitel", icon: .captions, isOn: $showsCaptions)
            DbfToggleButton(
                "Audiodeskription",
                icon: .audioDescription,
                isOn: .constant(false),
                hint: "Die Audiodeskription zu diesem Video entsteht noch."
            )
            .disabled(true)
        }
        DbfActions {
            DbfToggleButton("Fett", isOn: .constant(true), hint: Self.reason)
            DbfToggleButton("Kursiv", isOn: .constant(false), hint: Self.reason)
        }
        .disabled(true)
    }
}
