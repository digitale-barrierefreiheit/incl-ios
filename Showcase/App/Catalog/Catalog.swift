import SwiftUI

/// The list of all pages beside the page that people have chosen, or before it on a phone.
struct Catalog: View {
    /// The page that opens at once, if any.
    let firstPage: Page?

    /// The page that people have chosen.
    @State private var page: Page?

    /// How people look at the components.
    @State private var viewing = Viewing()

    /// The list and the page.
    var body: some View {
        NavigationSplitView {
            PageList(page: $page)
        } detail: {
            if let page {
                PageView(page: page)
                    .navigationTitle(page.title)
                    .toolbar { ViewingMenu(viewing: $viewing) }
            }
        }
        .modifier(viewing)
        .onAppear { page = firstPage }
    }
}
