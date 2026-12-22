import DbfUI
import SwiftUI

/// A segmented button whose segments are equally wide, one of which nobody can choose now.
struct PeriodSwitcher: View {
    /// The periods that a calendar shows.
    private enum Period {
        /// One day.
        case day

        /// Seven days.
        case week

        /// About thirty days.
        case month
    }

    /// What the calendar shows.
    @State private var period = Period.week

    /// The segments and the reason why one of them is gray.
    var body: some View {
        DbfSegmentedButton(
            "Zeitraum",
            selection: $period,
            options: [
                .init(.day, "Tag"),
                .init(.week, "Woche"),
                .init(
                    .month,
                    "Monat",
                    hint: "Die Termine des ganzen Monats werden noch geladen.",
                    isDisabled: true
                ),
            ],
            isEqualWidth: true
        )
    }
}
