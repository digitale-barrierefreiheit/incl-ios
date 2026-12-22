import DbfUI
import SwiftUI

/// The colors by their purpose.
struct ColorPage: View {
    /// The colors on each surface.
    var body: some View {
        ExamplePage {
            Example("Normale Seite", name: "color-on-page") { ColorList().dbfSurface(.page) }
            Example("Ruhige Fläche", name: "color-on-calm") { ColorList().dbfSurface(.calm) }
            Example("Betonte Fläche", name: "color-on-emphasis") { ColorList().dbfSurface(.emphasis) }
        }
    }
}
