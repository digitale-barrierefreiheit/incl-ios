import SwiftUI

/// The list of all pages in their groups.
struct PageList: View {
    /// The page that people have chosen.
    @Binding var page: Page?

    /// The groups below each other.
    var body: some View {
        List(selection: $page) {
            ForEach(PageGroup.allCases) { group in
                Section(group.title) {
                    ForEach(group.pages) { page in
                        NavigationLink(page.title, value: page)
                    }
                }
            }
        }
        .navigationTitle("InCL")
    }
}
