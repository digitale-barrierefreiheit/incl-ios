import DbfUI
import SwiftUI

/// The next events as cards, and below them a link to all.
struct EventCarousel: View {
    /// The page with all events.
    private static let events = URL(string: "https://digitale-barrierefreiheit.org/veranstaltungen")

    /// The cards and the link.
    var body: some View {
        DbfCarousel(
            "Termine",
            items: Event.allCases,
            description: \.name,
            itemLabel: "Termin",
            previousLabel: "Voriger Termin",
            nextLabel: "Nächster Termin",
            aspectRatio: nil
        ) { event in
            DbfCard("\(event.name)", destination: Self.events) {
                Text(event.text)
                Text(event.date)
            }
        }
        if let events = Self.events { DbfLink("Alle Termine", destination: events) }
    }
}
