import SwiftUI

/// The list of all pages beside the page that people have chosen, or before it on a phone.
struct Catalog: View {
    /// The page that opens at once, if any.
    let firstPage: Page?

    /// The page that people have chosen.
    @State private var page: Page?

    /// How people look at the components.
    @State private var viewing = Viewing()

    /// The list and the page, from which further pages may open.
    ///
    /// Whoever chooses another page in the list leaves them.
    var body: some View {
        NavigationSplitView {
            PageList(page: $page)
        } detail: {
            if let page {
                NavigationStack {
                    PageView(page: page)
                        .navigationTitle(page.title)
                        .toolbar { ViewingMenu(viewing: $viewing) }
                }
                .id(page)
            }
        }
        .modifier(viewing)
        .onAppear { page = firstPage }
    }
}
