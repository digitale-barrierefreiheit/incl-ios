import DbfUI
import SwiftUI

/// A setting with many possibilities, which applies at once.
struct ReminderSetting: View {
    /// The possibilities.
    private static let times = [
        "Nie", "Am selben Tag", "Einen Tag vorher", "Drei Tage vorher", "Eine Woche vorher",
        "Zwei Wochen vorher", "Einen Monat vorher",
    ]

    /// When the app reminds this person of an event.
    @State private var time: String? = "Einen Tag vorher"

    /// The dropdown, whose change gets lost, and its notice, which is as wide as the field.
    var body: some View {
        UnsavedSetting(value: $time, title: "Wir erinnern dich weiterhin einen Tag vorher.") {
            DbfDropdown(
                "Erinnerung an Termine",
                selection: $time,
                options: Self.times.map { .init($0, LocalizedStringKey($0)) },
                isSetting: true
            )
        }
        .dbfReadingWidth()
    }
}
