import DbfUI
import SwiftUI

/// The areas of an app.
struct NavigationPage: View {
    /// The area that people see.
    @State private var area = Area.events

    /// A small app with three areas, one of which has a button in the bar of its page.
    var body: some View {
        VStack {
            DbfNavigation(selection: $area, destinations: Area.allCases.map(\.destination)) { area in
                if area == .contact {
                    NavigationStack {
                        AreaPage(area: area).toolbar { Button("Anrufen") {} }
                    }
                } else {
                    AreaPage(area: area)
                }
            }
        }
        .exhibited(as: "navigation-areas")
    }
}
