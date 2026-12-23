import DbfUI
import SwiftUI

/// The areas of an app.
struct NavigationPage: View {
    /// The area that people see.
    @State private var area = Area.events

    /// A small app with three areas.
    var body: some View {
        VStack {
            DbfNavigation(selection: $area, destinations: Area.allCases.map(\.destination)) { area in
                ScrollView {
                    DbfSection {
                        DbfHeading(area.title, level: .h1)
                        Text(area.summary)
                        if area == .events { EventCards() }
                    }
                }
                .dbfSurface(.page)
            }
        }
        .exhibited(as: "navigation-areas")
    }
}
