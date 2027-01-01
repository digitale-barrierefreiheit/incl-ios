import DbfUI
import SwiftUI

/// The areas of an app.
struct NavigationPage: View {
    /// Whether each app has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// An app in which something waits, and for the pictures another one without.
    var body: some View {
        if isExampleAlone {
            MemberApp(areas: [.home, .events, .contact]).exhibited(as: "navigation-areas")
        }
        MemberApp(areas: [.home, .events, .messages]).exhibited(as: "navigation-count")
    }
}
