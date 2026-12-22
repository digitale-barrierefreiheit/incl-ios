import DbfUI
import SwiftUI

/// A question with short answers, of which people choose as many as they like.
struct WeekdayQuestion: View {
    /// The days on which meetings take place.
    private enum Weekday {
        /// The first day of the week.
        case monday

        /// The middle of the week.
        case wednesday

        /// The last working day of the week.
        case friday
    }

    /// The days that suit this person.
    @State private var days: Set<Weekday> = [.wednesday, .friday]

    /// The question and its answers.
    var body: some View {
        DbfCheckboxGroup(
            "An welchen Tagen hast du Zeit?",
            selection: $days,
            options: [
                .init(.monday, "Montag"),
                .init(.wednesday, "Mittwoch"),
                .init(.friday, "Freitag"),
            ],
            hint: "Wähle alle Tage aus, die passen.",
            isOptional: true,
            style: .toggleButtons()
        )
    }
}
