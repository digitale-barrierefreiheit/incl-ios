import DbfUI
import SwiftUI

/// A calendar, and above it the buttons with which people choose what it shows.
struct WeekCalendar: View {
    /// How much time the calendar shows.
    private enum Period {
        /// One day.
        case day

        /// Seven days.
        case week

        /// All days of a month.
        case month
    }

    /// The weeks in which something happens.
    private static let weeks: [LocalizedStringKey] = [
        "28.\u{00A0}Dezember bis 3.\u{00A0}Januar", "4. bis 10.\u{00A0}Januar", "11. bis 17.\u{00A0}Januar",
    ]

    /// Which of these weeks the calendar shows.
    @State private var week = 1

    /// How much time the calendar shows.
    @State private var period = Period.week

    /// The toolbar right above the title of the week.
    var body: some View {
        VStack(alignment: .leading, spacing: DbfTokens.Sizes.space4) {
            DbfToolbar("Zeitraum wählen", labels: .words) {
                DbfToolbarGroup {
                    DbfToolbarButton("Vorige Woche", direction: .backward, disabledReason: reasonAtStart) {
                        week -= 1
                    }
                    DbfToolbarButton("Nächste Woche", disabledReason: reasonAtEnd) { week += 1 }
                }
                DbfSegmentedButton(
                    "Zeitraum",
                    selection: $period,
                    options: [.init(.day, "Tag"), .init(.week, "Woche"), .init(.month, "Monat")],
                    isLegendHidden: true,
                    isCheckMarkHidden: true
                )
            }
            DbfHeading(Self.weeks[week], level: .h3)
        }
    }

    /// Why nobody can go back in the first week.
    private var reasonAtStart: LocalizedStringKey? {
        week > 0 ? nil : "Das ist die erste Woche mit Terminen."
    }

    /// Why nobody can go on in the last week.
    private var reasonAtEnd: LocalizedStringKey? {
        week < Self.weeks.count - 1 ? nil : "Das ist die letzte Woche mit Terminen."
    }
}
