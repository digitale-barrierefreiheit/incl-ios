import DbfUI
import SwiftUI

/// A small app for members of the association.
struct MemberApp: View {
    /// The areas in their order.
    let areas: [Area]

    /// The area that people see.
    @State private var area = Area.events

    /// How many messages nobody has read yet.
    @State private var unread = 3

    /// The navigation and the current area.
    var body: some View {
        VStack {
            DbfNavigation(
                selection: $area,
                destinations: areas.map { $0.destination(unread: unread) },
                content: page
            )
        }
    }

    /// Shows the first page of an area.
    ///
    /// One of them has a button in its bar.
    ///
    /// - Parameter area: The area.
    /// - Returns: Its page.
    @ViewBuilder private func page(of area: Area) -> some View {
        switch area {
        case .home, .events: AreaPage(area: area)
        case .messages: MessagesPage(unread: $unread)
        case .contact:
            NavigationStack {
                AreaPage(area: area).toolbar { Button("Anrufen") {} }
            }
        }
    }
}
