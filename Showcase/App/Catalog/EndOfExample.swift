import DbfUI
import SwiftUI

/// A line below an example that has the screen for itself.
///
/// It tells the tests where the example ends: how far they have to scroll, and where they cut its picture.
/// Nobody sees it, or it would stand in the pictures of whatever opens above an example.
struct EndOfExample: View {
    /// Whether the example has the whole screen for itself.
    @Environment(\.isExampleAlone) private var isExampleAlone

    /// The line, or nothing if other examples follow.
    var body: some View {
        if isExampleAlone {
            Text("Ende des Beispiels").dbfTextStyle(.small).foregroundStyle(.clear)
        }
    }
}
