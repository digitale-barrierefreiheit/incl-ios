import DbfUI
import SwiftUI
import TipKit

/// A tip of the system about something new, which people see until they close it.
struct CalloutPage: View {
    /// The example.
    var body: some View {
        ExamplePage {
            Example("Neu auf dieser Seite", name: "callout") {
                TipView(CalendarTip(), arrowEdge: .bottom)
                    .tipViewStyle(.dbf)
                    .tipBackground(.dbf(.surfaceRaised))
                ViewSwitcher()
            }
        }
    }
}

/// Tells that events now also stand in a calendar.
private struct CalendarTip: Tip {
    /// What is new.
    var title: Text {
        Text("Neu: Termine als Kalender ansehen")
    }

    /// What people can do now.
    var message: Text? {
        Text("Im Kalender siehst du einen ganzen Monat auf einmal.")
    }
}
