import DbfUI
import SwiftUI

/// A segmented button that shows events in another way at once.
struct ViewSwitcher: View {
    /// The ways to show events.
    private enum EventView {
        /// One event below the other.
        case list

        /// The events on their days.
        case calendar
    }

    /// How the app shows events.
    @State private var eventView = EventView.list

    /// The segments.
    var body: some View {
        DbfSegmentedButton(
            "Termine zeigen als",
            selection: $eventView,
            options: [.init(.list, "Liste"), .init(.calendar, "Kalender")]
        )
    }
}
