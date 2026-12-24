import DbfUI
import SwiftUI

/// The first page of an area.
struct AreaPage: View {
    /// The area.
    let area: Area

    /// The heading of the area and what people find in it.
    var body: some View {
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
