import DbfUI
import SwiftUI

/// Every example of all pages, each of them alone on the screen.
///
/// Here the script takes the pictures for the manual, and a test looks for barriers. Both go from one example
/// to the next without starting the app again.
struct Exhibition: View {
    /// The page whose examples come first.
    let firstPage: Page

    /// Whether the examples are light or dark.
    let mode: Start.Mode

    /// How many examples people have already left behind.
    @State private var position = 0

    /// The example, below the button that leads to the next one.
    ///
    /// The button stands outside of the example, so that its picture does not show it. Around both is the
    /// color of a page, but no surface: that would change the buttons which the system draws in its bars.
    /// Every example begins anew, also if it consists of the same parts as the one before it.
    var body: some View {
        Group(subviews: pages) { examples in
            VStack(alignment: .leading, spacing: 0) {
                Button("Nächstes Beispiel") { position += 1 }
                    .buttonStyle(.dbfQuiet)
                    .disabled(position + 1 >= examples.count)
                examples[position].id(position)
            }
        }
        .background(.dbf(.background))
        .environment(\.isExampleAlone, true)
        .preferredColorScheme(mode == .dark ? .dark : .light)
    }

    /// The first page and all pages after it, which consist of nothing but their examples here.
    private var pages: some View {
        ForEach(Page.allCases.drop { $0 != firstPage }) { PageView(page: $0) }
    }
}
